#include "xparameters.h"
#include "ff.h"
#include "xil_io.h"
#include "xstatus.h"
#include "xil_printf.h"
#include "Include/parser.h"
#include <stdint.h>
#include <stdlib.h>
#include <xil_util.h>
#include <xdevcfg.h>
#include <string.h>
#include "xil_cache.h"

#define PRG_ROM_BRAM_ADDR  XPAR_AXI_BRAM_CTRL_PRG_ROM_BASEADDR
#define CHR_ROM_BRAM_ADDR  XPAR_AXI_BRAM_CTRL_CHR_ROM_BASEADDR

#define HEADER_SIZE 16
#define DCFG_DEVICE_ID 0
#define MAX_BIT_SIZE (4 * 1024 * 1024)
#define FILE_NAME "" //uses find_first_nes if empty

static FATFS g_fatfs;
static uint8_t bit_buffer[MAX_BIT_SIZE] __attribute__((aligned(64)));
static XDcfg   dcfg_inst;

FRESULT find_first_nes(FILINFO *fno) {
    DIR dir;
    FRESULT res;

    res = f_opendir(&dir, "/");
    if (res != FR_OK) return res;

    while (1) {
        res = f_readdir(&dir, fno);
        if (res != FR_OK || &fno[0] == 0) break; // End of directory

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


/* ── DFX: load a partial bitstream by mapper number ── */
int load_mapper_bitstream(uint16_t mapper) {

    const char *filename;

    switch (mapper) {
        case 0:  filename = "nrom_p.bin"; break;
        case 1:  filename = "mmc1_p.bin"; break;
        case 2:  filename = "uxrom_p.bin"; break;
        default:
            xil_printf("ERROR: unsupported mapper %d\r\n", mapper);
            return XST_FAILURE;
    }

    xil_printf("Mapper %d: loading '%s'\r\n", mapper, filename);

    /* ── 1. Open partial bitstream ── */
    FIL     fil;
    FRESULT res;
    UINT    byte_read;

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
    res = f_read(&fil, bit_buffer, bit_size, &byte_read);
    if (res != FR_OK || byte_read != (UINT)bit_size) {
        xil_printf("ERROR: bitstream read failed (%d)\r\n", res);
        f_close(&fil);
        return XST_FAILURE;
    }
    f_close(&fil);

    /* ── 3. Initialise PCAP ── */
    XDcfg_Config *dcfg_cfg = XDcfg_LookupConfig(DCFG_DEVICE_ID);
    if (!dcfg_cfg) {
        xil_printf("ERROR: XDcfg_LookupConfig failed\r\n");
        return XST_FAILURE;
    }

    int status = XDcfg_CfgInitialize(&dcfg_inst, dcfg_cfg, XPAR_XDEVCFG_0_BASEADDR);
    if (status != XST_SUCCESS) {
        xil_printf("ERROR: XDcfg_CfgInitialize failed\r\n");
        return XST_FAILURE;
    }
    
    uint32_t *data_ptr = (uint32_t *)bit_buffer;
    for (uint32_t i = 0; i < (bit_size / 4); i++) {
        uint32_t word = data_ptr[i];
        data_ptr[i] = ((word & 0x000000FF) << 24) |
                      ((word & 0x0000FF00) << 8)  |
                      ((word & 0x00FF0000) >> 8)  |
                      ((word & 0xFF000000) >> 24);
    }

    /* ── 4. Set partial reconfiguration mode ── */
    XDcfg_EnablePCAP(&dcfg_inst);
    uint32_t ctrl = XDcfg_GetControlRegister(&dcfg_inst);
    ctrl |= XDCFG_CTRL_PCAP_PR_MASK;
    ctrl |= XDCFG_CTRL_PCAP_MODE_MASK;
    XDcfg_SetControlRegister(&dcfg_inst, ctrl);

     /* ── 5. Flush cache and transfer ── */
    xil_printf("Transferring bitstream to FPGA...\r\n");
    Xil_DCacheFlushRange((INTPTR)bit_buffer, bit_size);

    // Clear existing interrupts/errors before starting
    XDcfg_IntrClear(&dcfg_inst, XDCFG_IXR_ALL_MASK);

    int status2 = XDcfg_Transfer(
        &dcfg_inst,
        (uint32_t *)bit_buffer,
        bit_size / 4,
        (uint32_t *)XDCFG_DMA_INVALID_ADDRESS,
        0,
        XDCFG_NON_SECURE_PCAP_WRITE
    );
    
    if (status2 != XST_SUCCESS) {
        xil_printf("ERROR: XDcfg_Transfer failed\r\n");
        return XST_FAILURE;
    }

    /* ── 6. Poll for DMA Completion First ── */
    uint32_t isr = 0;
    while (!(isr & XDCFG_IXR_DMA_DONE_MASK)) {
        isr = XDcfg_IntrGetStatus(&dcfg_inst);
        if (isr & XDCFG_IXR_ERROR_FLAGS_MASK) {
            xil_printf("ERROR: PCAP error flags detected: 0x%08X\r\n", isr);
            return XST_FAILURE;
        }
    }

    /* ── 7. Poll for FPGA Configuration Done ── */
    while (!(XDcfg_IntrGetStatus(&dcfg_inst) & XDCFG_IXR_PCFG_DONE_MASK)) {
        // You might need a timeout here as you had before
    }
    
    // Clear final status
    XDcfg_IntrClear(&dcfg_inst, XDCFG_IXR_ALL_MASK);
    xil_printf("Mapper %d bitstream loaded OK\r\n", mapper);
    return XST_SUCCESS;
}


int main() {
    xil_printf("Starting...\r\n");
    
    FIL fil;
    FRESULT res;
    UINT byte_read;
    FILINFO fno;
    const char* target_name;
    uint8_t header_buffer[HEADER_SIZE];
    
    res = f_mount(&g_fatfs, "0:/", 1);
    if (res != FR_OK) {
        xil_printf("ERROR: mount failed\r\n");
        return XST_FAILURE;
    }
    xil_printf("Mounted OK\r\n");
    
    
    if (find_first_nes(&fno) != FR_OK) {
        xil_printf("ERROR: No .nes file found!\r\n");
        return XST_FAILURE;
    }
    
    if (strlen(FILE_NAME) > 0) {
        target_name = FILE_NAME;
    } else {
        target_name = fno.fname;
    }
    
    xil_printf("Target ROM: %s (%u bytes)\r\n", target_name, (uint32_t)fno.fsize);
    
    res = f_open(&fil, target_name, FA_READ);
    if (res != FR_OK) {
        xil_printf("ERROR: open failed\r\n");
        return XST_FAILURE;
    }
    xil_printf("File opened OK\r\n");

    res = f_read(&fil, header_buffer, HEADER_SIZE, &byte_read);
    if (res != FR_OK || byte_read != HEADER_SIZE) {
        xil_printf("ERROR: header read failed (%d)\r\n", res);
        f_close(&fil);
        return XST_FAILURE;
    }

    Nes_2_Header_t header;
    if (!ines_parse_header(header_buffer, &header)) {
        xil_printf("ERROR: header parse failed.\r\n");
        f_close(&fil);
        return XST_FAILURE;
    }
    
    ines_print_header(header);

    /* ── Load mapper bitstream via DFX ── */
    if (load_mapper_bitstream(header.mapper) != XST_SUCCESS) {
        xil_printf("ERROR: DFX load failed\r\n");
        f_close(&fil);
        return XST_FAILURE;
    }
    
    uint32_t trainer_size = header.trainer ? 512 : 0;
    uint32_t prg_size     = header.prg_rom_size;
    uint32_t chr_size     = header.chr_rom_size;
    uint32_t total_size = trainer_size + prg_size + chr_size;
    uint8_t* data = malloc(total_size);
    
    xil_printf("Reading PRG and CHR ROM (%d bytes)...\r\n", total_size);
    res = f_read(&fil, data, total_size, &byte_read);
    if (res != FR_OK || byte_read != total_size) {
        xil_printf("ERROR: PRG and CHR ROM read failed (%d)\r\n", res);
        f_close(&fil);
        return XST_FAILURE;
    }
    
    Nes_2_t nes;
    if (!ines_parse_data(data, &header, &nes)) {
        xil_printf("ERROR: failed to parse data\r\n");
        f_close(&fil);
        return XST_FAILURE;
    }

    f_close(&fil);
    xil_printf("File read OK\r\n");

    xil_printf("Writing PRG ROM to BRAM at 0x%08X...\r\n", PRG_ROM_BRAM_ADDR);
    for (uint32_t i = 0; i < prg_size; i++) {
        Xil_Out8(PRG_ROM_BRAM_ADDR + i, nes.prg_rom[i]);
    }
    xil_printf("PRG ROM written OK\r\n");
    
    xil_printf("Writing CHR ROM to BRAM at 0x%08X...\r\n", CHR_ROM_BRAM_ADDR);
    for (uint32_t i = 0; i < chr_size; i++) {
        Xil_Out8(CHR_ROM_BRAM_ADDR + i, nes.chr_rom[i]);
    }
    xil_printf("CHR ROM written OK\r\n");

    xil_printf("Done. PRG: %d bytes, CHR: %d bytes written to BRAM\r\n",
               prg_size, chr_size);
               
    free(data);
    return XST_SUCCESS;
}