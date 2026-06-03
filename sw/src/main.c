#include "ff.h"
#include "parser.h"
#include "platform.h"
#include "xil_assert.h"
#include "xil_io.h"
#include "xil_printf.h"
#include "xstatus.h"
#include <stdint.h>
#include <xdevcfg.h>
#include <xil_util.h>
#include <xparameters_ps.h>

#define MAX_BIT_SIZE (4 * 1024 * 1024)
#define TARGET_FILEPATH_OVERRIDE ""

static FATFS g_fatfs;
static uint8_t g_bit_buf[MAX_BIT_SIZE] __attribute__((aligned(64)));

typedef union {
    struct {
        uint32_t nametable_arrangement : 1;
        uint32_t prg_size : 1;
    } config;
    uint32_t word;
} NROM_RP_Config_t;

typedef union {
    struct {
        uint32_t nametable_arrangement : 1;
        uint32_t prg_size : 3;
    } config;
    uint32_t word;
} UXROM_RP_Config_t;

NROM_RP_Config_t nrom_rp_config_from_ines_header(Nes_2_Header_t header) {
    NROM_RP_Config_t config = {
        .config = {
            .nametable_arrangement = ~header.mirroring,
            .prg_size = header.prg_rom_size == 16 * 1024 ? 0 : 1}};
    return config;
}

UXROM_RP_Config_t uxrom_rp_config_from_ines_header(Nes_2_Header_t header) {
    UXROM_RP_Config_t config = {
        .config = {
            .nametable_arrangement = ~header.mirroring,
            .prg_size = header.prg_rom_size == 1 << (header.prg_rom_size / (16 * 1024) - 1)}};
    return config;
}

typedef enum Mapper_ID {
    MAPPER_ID_NROM = 0,
    MAPPER_ID_MMC1 = 1,
    MAPPER_ID_UXROM = 2
} Mapper_ID_t;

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

int main() {
    // volatile char value = *(volatile char*)0x10000000;
    // xil_printf("This is uxrom data in BOOT.BIN: %02x", value);

    platform_init();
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

    FIL nes_file;

    res = f_open(&nes_file, target_filepath, FA_READ);
    if (res != FR_OK) {
        xil_printf("ERROR: open failed\r\n");
        return XST_FAILURE;
    }
    xil_printf("File opened OK\r\n");

    res = f_read(&nes_file, header_buffer, HEADER_SIZE, &byte_read);
    if (res != FR_OK || byte_read != HEADER_SIZE) {
        xil_printf("ERROR: header read failed (%d)\r\n", res);
        f_close(&nes_file);
        return XST_FAILURE;
    }

    Nes_2_Header_t header;
    if (!ines_parse_header_from_bytes(header_buffer, &header)) {
        xil_printf("ERROR: header parse failed.\r\n");
        f_close(&nes_file);
        return XST_FAILURE;
    }

    ines_print_header(header);

    {
        // read partial bitstream based on mapper ID and populate g_bit_buffer
        FIL bit_handle;
        const char* bit_filepath;

        switch (header.mapper) {
        case MAPPER_ID_NROM:
            bit_filepath = "nrom_p.bin";
            break;
        case MAPPER_ID_MMC1:
            bit_filepath = "mmc1_p.bin";
            break;
        case MAPPER_ID_UXROM:
            bit_filepath = "uxrom_p.bin";
            break;
        default:
            xil_printf("ERROR: unsupported mapper %d\r\n", header.mapper);
            return XST_FAILURE;
        }

        xil_printf("Mapper %d: loading '%s'\r\n", header.mapper, bit_filepath);

        res = f_open(&bit_handle, bit_filepath, FA_READ);
        if (res != FR_OK) {
            xil_printf("ERROR: could not open '%s' (%d)\r\n", bit_filepath, res);
            return XST_FAILURE;
        }

        FSIZE_t bit_size = f_size(&bit_handle);
        xil_printf("Bitstream size: %d bytes\r\n", (uint32_t)bit_size);

        if (bit_size > MAX_BIT_SIZE) {
            xil_printf("ERROR: bitstream too large\r\n");
            f_close(&bit_handle);
            return XST_FAILURE;
        }

        // read bitstream into buffer
        res = f_read(&bit_handle, g_bit_buf, bit_size, &byte_read);
        if (res != FR_OK || byte_read != (UINT)bit_size) {
            xil_printf("ERROR: bitstream read failed (%d)\r\n", res);
            f_close(&bit_handle);
            return XST_FAILURE;
        }
        f_close(&bit_handle);

        // NOTE: .bit files are native little-endian (designed for JTAG)
        // while PCAP requires swapped word byte order
        // must be done before bitstream verification
        for (uint32_t i = 0; i < bit_size / 4; i++) {
            // must ensure that g_bit_buf is a uint32_t pointer
            uint32_t* ptr = (uint32_t*)g_bit_buf;
            uint32_t word = ptr[i];
            ptr[i] = ((word & 0x000000FF) << 24) |
                     ((word & 0x0000FF00) << 8) |
                     ((word & 0x00FF0000) >> 8) |
                     ((word & 0xFF000000) >> 24);
        }

        int status = verify_partial_bitstream((uint32_t*)g_bit_buf, bit_size / 4);
        if (status != XST_SUCCESS) {
            return status;
        }

        if (dfx_decouple() != XST_SUCCESS) {
            return XST_FAILURE;
        }

        if (transfer_partial_bitstream_over_pcap((uint32_t*)g_bit_buf, bit_size / 4) != XST_SUCCESS) {
            xil_printf("ERROR: DFX load failed\r\n");
            dfx_recouple(); // best-effort re-enable before returning
            return XST_FAILURE;
        }

        if (dfx_recouple() != XST_SUCCESS) {
            return XST_FAILURE;
        }
    }

    switch (header.mapper) {
    case MAPPER_ID_NROM: {
        NROM_RP_Config_t config = nrom_rp_config_from_ines_header(header);
        write_reconfigurable_partition_config(config.word);
        xil_printf("NROM config set to: %02x\r\n", config.word);
    } break;
    case MAPPER_ID_MMC1:
        xil_printf("ERROR: MMC1 hardware config not yet implemented\r\n");
        return XST_FAILURE;
    case MAPPER_ID_UXROM: {
        UXROM_RP_Config_t config = uxrom_rp_config_from_ines_header(header);
        write_reconfigurable_partition_config(config.word);
        xil_printf("UxROM config set to: %02x\r\n", config.word);
    } break;
    default:
        xil_printf("ERROR: unsupported mapper %d\r\n", header.mapper);
        return XST_FAILURE;
    }

    uint32_t trainer_size = header.trainer ? 512 : 0;
    uint32_t prg_size = header.prg_rom_size;
    uint32_t chr_size = header.chr_rom_size;
    uint32_t total_size = trainer_size + prg_size + chr_size;
    uint8_t data[total_size]; // FIX: ensure enough stack space

    xil_printf("Reading PRG+CHR ROM (%d bytes)...\r\n", total_size);
    UINT byte_read_rom;
    res = f_read(&nes_file, data, total_size, &byte_read_rom);
    if (res != FR_OK || byte_read_rom != total_size) {
        xil_printf("ERROR: ROM read failed (%d)\r\n", res);
        f_close(&nes_file);
        return XST_FAILURE;
    }
    f_close(&nes_file);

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
