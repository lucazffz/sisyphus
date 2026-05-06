#include "xparameters.h"
#include "ff.h"
#include "xil_io.h"
#include "xstatus.h"
#include "xil_printf.h"
#include "Include/parser.h"
#include <stdint.h>
#include <stdlib.h>
#include <xil_util.h>

#define PRG_ROM_BRAM_ADDR  XPAR_AXI_BRAM_CTRL_PRG_ROM_BASEADDR
#define CHR_ROM_BRAM_ADDR  XPAR_AXI_BRAM_CTRL_CHR_ROM_BASEADDR

#define FILE_NAME "ice.nes"
#define HEADER_SIZE 16

static FATFS g_fatfs;

int main() {
    xil_printf("Starting...\r\n");
    
    FIL fil;
    FRESULT res;
    UINT byte_read;
    uint8_t header_buffer[HEADER_SIZE];

    res = f_mount(&g_fatfs, "0:/", 1);
    if (res != FR_OK) {
        xil_printf("ERROR: mount failed\r\n");
        return XST_FAILURE;
    }
    xil_printf("Mounted OK\r\n");

    res = f_open(&fil, FILE_NAME, FA_READ);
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