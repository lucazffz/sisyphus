#include "ff.h"
#include "parser.h"
#include "sleep.h"
#include "xgpiops.h"
#include "xil_io.h"
#include "xil_printf.h"
#include "xparameters.h"
#include "xstatus.h"
#include <stdint.h>
#include <stdlib.h>
#include <xdevcfg.h>
#include <xgpiops_hw.h>
#include <xil_util.h>
#include <xparameters_ps.h>

/* BRAM sizes from xparameters HIGHADDR. PRG is currently only 8 KB — writes
 * beyond HIGHADDR hit an unmapped AXI address and hang the PS. Resize the
 * axi_bram_ctrl_prg_rom_bram in the BD (NROM needs 32 KB, UxROM 512 KB). */
#define PRG_ROM_BRAM_ADDR XPAR_AXI_BRAM_CTRL_PRG_ROM_BASEADDR
#define PRG_ROM_BRAM_SIZE (XPAR_AXI_BRAM_CTRL_PRG_ROM_HIGHADDR - XPAR_AXI_BRAM_CTRL_PRG_ROM_BASEADDR + 1)
#define CHR_ROM_BRAM_ADDR XPAR_AXI_BRAM_CTRL_CHR_ROM_BASEADDR
#define CHR_ROM_BRAM_SIZE (XPAR_AXI_BRAM_CTRL_CHR_ROM_HIGHADDR - XPAR_AXI_BRAM_CTRL_CHR_ROM_BASEADDR + 1)

#define HEADER_SIZE 16
#define DCFG_DEVICE_ID 0
#define GPIO_DEVICE_ID 0
#define SD_CD_PIN 0
#define MAX_BIT_SIZE (4 * 1024 * 1024)
#define TARGET_FILEPATH_OVERRIDE ""

/* DFX decoupler register offsets (see dfx_decoupler.v) */
#define DECOUPLER_BASE XPAR_MAPPER_HEIR_DFX_DECOUPLER_0_BASEADDR
#define DECOUPLER_REG_CTRL (DECOUPLER_BASE + 0x00)   /* [0] rw: 1=decouple, 0=couple */
#define DECOUPLER_REG_STATUS (DECOUPLER_BASE + 0x04) /* [0] ro: mirrors CTRL[0]       */
#define DECOUPLER_TIMEOUT_US 1000

/* Zynq SLCR — used to pulse the FPGA reset after DFX so the RM's AXI slave
 * re-initialises. proc_sys_reset only fires at PS boot; after partial
 * reconfiguration the new RM comes up with aresetn never toggled, leaving
 * its AWREADY deasserted and causing the PS to hang on the first AXI write. */
#define SLCR_UNLOCK 0xF8000008U
#define SLCR_LOCK 0xF8000004U
#define SLCR_FPGA_RST_CTRL 0xF8000240U
#define SLCR_UNLOCK_KEY 0xDF0DU
#define SLCR_LOCK_KEY 0x767BU

static FATFS g_fatfs;
static uint8_t g_bit_buffer[MAX_BIT_SIZE] __attribute__((aligned(64)));
static XDcfg g_dcfg_inst;
static int g_dcfg_ready = 0;

typedef enum Mapper_ID {
    MAPPER_ID_NROM = 0,
    MAPPER_ID_MMC1 = 1,
    MAPPER_ID_UXROM = 2
} Mapper_ID_t;

/* ── DFX decoupler helpers ── */

// Isolate the RP from static logic. Returns XST_FAILURE on timeout.
static int dfx_decouple(void) {
    Xil_Out32(DECOUPLER_REG_CTRL, 1);
    for (int i = 0; i < DECOUPLER_TIMEOUT_US; i++) {
        if (Xil_In32(DECOUPLER_REG_STATUS) & 0x1) {
            return XST_SUCCESS;
        }
        usleep(1);
    }
    xil_printf("ERROR: decoupler did not assert within %d us\r\n", DECOUPLER_TIMEOUT_US);
    return XST_FAILURE;
}

// Reconnect the RP to static logic. Returns XST_FAILURE on timeout.
static int dfx_recouple(void) {
    Xil_Out32(DECOUPLER_REG_CTRL, 0);
    for (int i = 0; i < DECOUPLER_TIMEOUT_US; i++) {
        if (!(Xil_In32(DECOUPLER_REG_STATUS) & 0x1)) {
            return XST_SUCCESS;
        }
        usleep(1);
    }
    xil_printf("ERROR: decoupler did not deassert within %d us\r\n", DECOUPLER_TIMEOUT_US);
    return XST_FAILURE;
}

// Pulse the FPGA reset via SLCR to bring the newly-loaded RM's AXI slave out
// of reset. BRAM contents survive (block RAM cells are not FF-based).
static void dfx_reset_rm(void) {
    Xil_Out32(SLCR_UNLOCK, SLCR_UNLOCK_KEY);
    Xil_Out32(SLCR_FPGA_RST_CTRL, 0x1); // assert FPGA reset
    usleep(10);
    Xil_Out32(SLCR_FPGA_RST_CTRL, 0x0); // deassert
    Xil_Out32(SLCR_LOCK, SLCR_LOCK_KEY);
    usleep(1000); // wait for proc_sys_reset to release peripheral_aresetn
}

// FRESULT nes_find_file()

/* ── Bitstream compatibility verification ────────────────────────────────────
 *
 * Level 1 — IDCODE: parsed from the bitstream after byte-swap. Catches
 *   wrong-device binaries. The sync word (0xAA995566) is followed by
 *   configuration packets; a Type-1 write to the IDCODE register
 *   (packet header 0x30018001) carries the device code.
 *
 * Level 2 — UserID: the static design embeds a 32-bit version word via
 *   set_property BITSTREAM.CONFIG.USERID in Vivado (packet 0x3002C001).
 *   After loading the static bitstream the PS can read it back from the
 *   devcfg USR_ACCESS register. Partial bitstreams built against the same
 *   static implementation carry the same word; a mismatch means the partial
 *   was built against a different static design and must not be loaded.
 *
 * Call verify_partial_bitstream() AFTER the byte-swap, BEFORE XDcfg_Transfer.
 */

#define ZYNQ_XC7Z020_IDCODE 0x03727093U /* silicon rev in bits[31:28], masked below */
#define BS_SYNC_WORD 0xAA995566U
#define BS_PKT_IDCODE_WRITE 0x30018001U /* Type-1, write 1 word, reg=IDCODE(12)     */
#define BS_PKT_USERID_WRITE 0x3002C001U /* Type-1, write 1 word, reg=USR_ACCESS(22) */

/* Read the UserID the static bitstream embedded into the device. */
static uint32_t read_static_userid(void) {
    /* USR_ACCESS is at devcfg offset 0x34 (XDCFG_USR_REG). */
    return Xil_In32(XPAR_XDEVCFG_0_BASEADDR + 0x34);
}

static int verify_partial_bitstream(const uint32_t* words, uint32_t nwords) {
    /* Find sync word. */
    uint32_t si = UINT32_MAX;
    for (uint32_t i = 0; i < nwords; i++) {
        if (words[i] == BS_SYNC_WORD) {
            si = i;
            break;
        }
    }
    if (si == UINT32_MAX) {
        xil_printf("ERROR: bitstream: sync word not found\r\n");
        return XST_FAILURE;
    }

    int idcode_ok = 0;
    int userid_ok = 0;
    uint32_t static_uid = read_static_userid();

    for (uint32_t i = si + 1; i + 1 < nwords; i++) {
        if (words[i] == BS_PKT_IDCODE_WRITE) {
            uint32_t idcode = words[i + 1] & 0x0FFFFFFFU; /* ignore rev nibble */
            if (idcode != (ZYNQ_XC7Z020_IDCODE & 0x0FFFFFFFU)) {
                xil_printf("ERROR: bitstream IDCODE 0x%08X does not match device 0x%08X\r\n",
                           words[i + 1], ZYNQ_XC7Z020_IDCODE);
                return XST_FAILURE;
            }
            idcode_ok = 1;
        } else if (words[i] == BS_PKT_USERID_WRITE) {
            uint32_t partial_uid = words[i + 1];
            if (static_uid != 0 && partial_uid != static_uid) {
                xil_printf("ERROR: partial UserID 0x%08X != static UserID 0x%08X"
                           " — rebuild partials against current static design\r\n",
                           partial_uid, static_uid);
                return XST_FAILURE;
            }
            userid_ok = 1;
        }
        if (idcode_ok && userid_ok) {
            break;
        }
    }

    if (!idcode_ok) {
        xil_printf("WARN: IDCODE packet not found in bitstream\r\n");
    }
    if (!userid_ok) {
        xil_printf("WARN: UserID packet not found — set BITSTREAM.CONFIG.USERID in Vivado\r\n");
    }

    return XST_SUCCESS;
}

/* ── DFX: load a partial bitstream by mapper number ── */
int load_mapper_bitstream(uint16_t mapper) {
    // FIX: doenst give error on outdated/invalid/non-working binary file
    // reconfiguration just silently fails
    const char* filename;

    switch (mapper) {
    case MAPPER_ID_NROM:
        filename = "nrom_p.bin";
        break;
    case MAPPER_ID_MMC1:
        filename = "mmc1_p.bin";
        break;
    case MAPPER_ID_UXROM:
        filename = "uxrom_p.bin";
        break;
    default:
        xil_printf("ERROR: unsupported mapper %d\r\n", mapper);
        return XST_FAILURE;
    }

    xil_printf("Mapper %d: loading '%s'\r\n", mapper, filename);

    /* ── 1. Open partial bitstream ── */
    FIL fil;
    FRESULT res;
    UINT byte_read;

    res = f_open(&fil, filename, FA_READ);
    if (res != FR_OK) {
        xil_printf("ERROR: could not open '%s' (%d)\r\n", filename, res);
        return XST_FAILURE;
    }

    FSIZE_t bit_size = f_size(&fil);
    xil_printf("Bitstream size: %d bytes\r\n", (uint32_t)bit_size);

    if (bit_size > MAX_BIT_SIZE) {
        xil_printf("ERROR: bitstream too large\r\n");
        f_close(&fil);
        return XST_FAILURE;
    }

    /* ── 2. Read bitstream into buffer ── */
    res = f_read(&fil, g_bit_buffer, bit_size, &byte_read);
    if (res != FR_OK || byte_read != (UINT)bit_size) {
        xil_printf("ERROR: bitstream read failed (%d)\r\n", res);
        f_close(&fil);
        return XST_FAILURE;
    }
    f_close(&fil);

    /* ── 3. PCAP already initialised in main(); just verify ── */
    if (!g_dcfg_ready) {
        xil_printf("ERROR: XDcfg not initialised\r\n");
        return XST_FAILURE;
    }

    uint32_t* data_ptr = (uint32_t*)g_bit_buffer;
    for (uint32_t i = 0; i < (bit_size / 4); i++) {
        uint32_t word = data_ptr[i];
        data_ptr[i] = ((word & 0x000000FF) << 24) |
                      ((word & 0x0000FF00) << 8) |
                      ((word & 0x00FF0000) >> 8) |
                      ((word & 0xFF000000) >> 24);
    }

    if (verify_partial_bitstream(data_ptr, bit_size / 4) != XST_SUCCESS) {
        return XST_FAILURE;
    }

    /* ── 4. Set partial reconfiguration mode ── */
    XDcfg_EnablePCAP(&g_dcfg_inst);
    uint32_t ctrl = XDcfg_GetControlRegister(&g_dcfg_inst);
    ctrl |= XDCFG_CTRL_PCAP_PR_MASK;
    ctrl |= XDCFG_CTRL_PCAP_MODE_MASK;
    XDcfg_SetControlRegister(&g_dcfg_inst, ctrl);

    /* ── 5. Flush cache and transfer ── */
    xil_printf("Transferring bitstream to FPGA...\r\n");
    Xil_DCacheFlushRange((INTPTR)g_bit_buffer, bit_size);

    // Clear existing interrupts/errors before starting
    XDcfg_IntrClear(&g_dcfg_inst, XDCFG_IXR_ALL_MASK);

    int status2 = XDcfg_Transfer(
        &g_dcfg_inst,
        (uint32_t*)g_bit_buffer,
        bit_size / 4,
        (uint32_t*)XDCFG_DMA_INVALID_ADDRESS,
        0,
        XDCFG_NON_SECURE_PCAP_WRITE);

    if (status2 != XST_SUCCESS) {
        xil_printf("ERROR: XDcfg_Transfer failed\r\n");
        return XST_FAILURE;
    }

    /* ── 6. Poll for DMA Completion First ── */
    uint32_t isr = 0;
    while (!(isr & XDCFG_IXR_DMA_DONE_MASK)) {
        isr = XDcfg_IntrGetStatus(&g_dcfg_inst);
        if (isr & XDCFG_IXR_ERROR_FLAGS_MASK) {
            xil_printf("ERROR: PCAP error flags detected: 0x%08X\r\n", isr);
            return XST_FAILURE;
        }
    }

    /* ── 7. Poll for FPGA Configuration Done ── */
    while (!(XDcfg_IntrGetStatus(&g_dcfg_inst) & XDCFG_IXR_PCFG_DONE_MASK)) {
        // You might need a timeout here as you had before
    }

    // Clear final status
    XDcfg_IntrClear(&g_dcfg_inst, XDCFG_IXR_ALL_MASK);
    xil_printf("Mapper %d bitstream loaded OK\r\n", mapper);
    return XST_SUCCESS;
}

FRESULT find_first_nes(FILINFO* fno) {
    DIR dir;
    FRESULT res;

    res = f_opendir(&dir, "/");
    if (res != FR_OK) {
        return res;
    }

    while (1) {
        res = f_readdir(&dir, fno);
        if (res != FR_OK || &fno[0] == 0) {
            break; // End of directory
        }

        if (!(fno->fattrib & AM_DIR)) {
            if (strstr(fno->fname, ".nes") || strstr(fno->fname, ".NES")) {
                f_closedir(&dir);
                return FR_OK;
            }
        }
    }

    f_closedir(&dir);
    return FR_NO_FILE;
}

static XGpioPs g_gpio;

int run() {
    xil_printf("Starting...\r\n");

    FRESULT res;
    UINT byte_read;
    uint8_t header_buffer[HEADER_SIZE];
    FILINFO nes_file_info;
    char* target_filepath;

    res = f_mount(&g_fatfs, "0:/", 1);
    if (res != FR_OK) {
        xil_printf("ERROR: mount failed\r\n");
        return XST_FAILURE;
    }
    xil_printf("Mounted OK\r\n");

    if (find_first_nes(&nes_file_info) != FR_OK) {
        xil_printf("ERROR: No .nes file found!\r\n");
        return XST_FAILURE;
    }

    if (strlen(TARGET_FILEPATH_OVERRIDE) > 0) {
        target_filepath = TARGET_FILEPATH_OVERRIDE;
    } else {
        target_filepath = nes_file_info.fname;
    }

    xil_printf("Target ROM: %s (%u bytes)\r\n", target_filepath, (uint32_t)nes_file_info.fsize);

    FIL file;

    res = f_open(&file, target_filepath, FA_READ);
    if (res != FR_OK) {
        xil_printf("ERROR: open failed\r\n");
        return XST_FAILURE;
    }
    xil_printf("File opened OK\r\n");

    res = f_read(&file, header_buffer, HEADER_SIZE, &byte_read);
    if (res != FR_OK || byte_read != HEADER_SIZE) {
        xil_printf("ERROR: header read failed (%d)\r\n", res);
        f_close(&file);
        return XST_FAILURE;
    }

    Nes_2_Header_t header;
    if (!ines_parse_header(header_buffer, &header)) {
        xil_printf("ERROR: header parse failed.\r\n");
        f_close(&file);
        return XST_FAILURE;
    }

    ines_print_header(header);

    /* ── Load mapper bitstream via DFX ── */
    if (dfx_decouple() != XST_SUCCESS) {
        return XST_FAILURE;
    }

    if (load_mapper_bitstream(header.mapper) != XST_SUCCESS) {
        xil_printf("ERROR: DFX load failed\r\n");
        dfx_recouple(); // best-effort re-enable before returning
        return XST_FAILURE;
    }

    if (dfx_recouple() != XST_SUCCESS) {
        return XST_FAILURE;
    }

    // dfx_reset_rm(); // pulse FPGA reset so RM's AXI slave initialises properly

    /* ── Configure mapper registers (AXI path to RM now live) ── */

    // FIX: PS silently hangs on non-working AXI write/read, example due to
    // corrupt mapper partition binary, add a timeout with warning
    switch (header.mapper) {
    case 0: {
        uint32_t prg_size_sel = header.prg_rom_size == 16 * 1024 ? 0b00 : 0b10;
        uint32_t nametable_arrangement_sel = ~header.mirroring & 0x1;
        uint32_t mapper_conf = prg_size_sel | nametable_arrangement_sel;
        xil_printf("INFO: NROM hardware config: %02X\r\n", mapper_conf);
        Xil_Out32(XPAR_MAPPER_HEIR_MAPPER_AXI_NROM_CONFIG_0_BASEADDR, mapper_conf);
    } break;
    case 1:
        xil_printf("ERROR: MMC1 hardware config not yet implemented\r\n");
        return XST_FAILURE;
    case 2: {
        uint32_t prg_size_sel = 1 << (header.prg_rom_size / (16 * 1024) - 1);
        uint32_t nametable_arrangement_sel = ~header.mirroring & 0x1;
        uint32_t mapper_conf = prg_size_sel | nametable_arrangement_sel;
        xil_printf("INFO: UxROM hardware config: %02X\r\n", mapper_conf);
        Xil_Out32(XPAR_MAPPER_HEIR_MAPPER_AXI_NROM_CONFIG_0_BASEADDR, mapper_conf);
    } break;
    default:
        xil_printf("ERROR: unsupported mapper %d\r\n", header.mapper);
        return XST_FAILURE;
    }

    /* ── Read ROM data and write to BRAM (before DFX) ────────────────────────
     * The SLCR FPGA reset in dfx_reset_rm() resets axi_bram_ctrl along with
     * the RM. Block RAM cells retain data through reset, so writing first and
     * reconfiguring second means the BRAM write never races with SLCR reset. */
    uint32_t trainer_size = header.trainer ? 512 : 0;
    uint32_t prg_size = header.prg_rom_size;
    uint32_t chr_size = header.chr_rom_size;
    uint32_t total_size = trainer_size + prg_size + chr_size;
    uint8_t data[total_size]; // FIX: ensure enough stack space

    xil_printf("Reading PRG+CHR ROM (%d bytes)...\r\n", total_size);
    UINT byte_read_rom;
    res = f_read(&file, data, total_size, &byte_read_rom);
    if (res != FR_OK || byte_read_rom != total_size) {
        xil_printf("ERROR: ROM read failed (%d)\r\n", res);
        f_close(&file);
        return XST_FAILURE;
    }
    f_close(&file);

    Nes_2_t nes;
    if (!ines_parse_data(data, &header, &nes)) {
        xil_printf("ERROR: failed to parse ROM data\r\n");
        return XST_FAILURE;
    }

    if (prg_size > PRG_ROM_BRAM_SIZE) {
        xil_printf("ERROR: PRG ROM (%d bytes) exceeds total BRAM capacity (%d bytes)\r\n",
                   prg_size,
                   PRG_ROM_BRAM_SIZE);
        return XST_FAILURE;
    }

    if (chr_size > CHR_ROM_BRAM_SIZE) {
        xil_printf("ERROR: CHR ROM (%d bytes) exceeds total BRAM capacity (%d bytes)\r\n",
                   chr_size,
                   CHR_ROM_BRAM_SIZE);
        return XST_FAILURE;
    }

    xil_printf("Writing PRG ROM (%d bytes) to BRAM...\r\n", prg_size);
    for (uint32_t i = 0; i < prg_size; i++) {
        Xil_Out8(PRG_ROM_BRAM_ADDR + i, nes.prg_rom[i]);
    }

    xil_printf("Writing CHR ROM (%d bytes) to BRAM...\r\n", chr_size);
    for (uint32_t i = 0; i < chr_size; i++) {
        Xil_Out8(CHR_ROM_BRAM_ADDR + i, nes.chr_rom[i]);
    }

    xil_printf("BRAM loaded OK\r\n");

    xil_printf("Done\r\n");
    return XST_SUCCESS;
}

int main() {
    // init_platform();
    // for (;;) {
    //     xil_printf("hello world");
    //     // usleep(10000000); // poll every 100 ms
    // }

    XGpioPs_Config* cfg = XGpioPs_LookupConfig(GPIO_DEVICE_ID);
    XGpioPs_CfgInitialize(&g_gpio, cfg, cfg->BaseAddr);
    XGpioPs_SetDirection(&g_gpio, SD_CD_PIN, 0); // input

    /* One-time PCAP init */
    XDcfg_Config* dcfg_cfg = XDcfg_LookupConfig(DCFG_DEVICE_ID);
    if (dcfg_cfg && XDcfg_CfgInitialize(&g_dcfg_inst, dcfg_cfg, XPAR_XDEVCFG_0_BASEADDR) == XST_SUCCESS) {
        g_dcfg_ready = 1;
    } else {
        xil_printf("WARNING: XDcfg init failed — DFX will not work\r\n");
    }

    bool prev_inserted = false;
    xil_printf("Waiting for SD card to be inserted...\r\n");

    while (1) {
        bool inserted = XGpioPs_ReadPin(&g_gpio, SD_CD_PIN) == 0;
        if (inserted && !prev_inserted) {
            xil_printf("SD card inserted - starting execution\r\n");
            run();
        } else if (!inserted && prev_inserted) {
            xil_printf("SD card removed\r\n");
        }

        prev_inserted = inserted;
        // usleep(1000000); // poll every 100 ms
    }

    // cleanup_platform();
}
