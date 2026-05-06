#include "xparameters.h"
#include "ff.h"
#include "xil_io.h"
#include "xstatus.h"
#include "xil_printf.h"
#include "Include/parser.h"

#define FILE_NAME "ice.nes"
#define HEADER_SIZE 16
#define BUFFER_SIZE 1024

static FATFS fatfs;

int main() {
    xil_printf("Starting...\r\n");  // <-- simplest possible print test
    
    FIL fil;
    FRESULT res;
    UINT br;
    uint8_t header_buffer[HEADER_SIZE];
    u8 buffer[BUFFER_SIZE];

    res = f_mount(&fatfs, "0:/", 1);
    if (res != FR_OK) {
        print("ERROR: mount failed\r\n");
        return XST_FAILURE;
    }
    print("Mounted OK\r\n");

    res = f_open(&fil, FILE_NAME, FA_READ);
    if (res != FR_OK) {
        print("ERROR: open failed\r\n");
        return XST_FAILURE;
    }
    print("File opened OK\r\n");

    res = f_read(&fil, header_buffer, HEADER_SIZE, &br);
    if (res != FR_OK) {
        print("ERROR: read failed\r\n");
        f_close(&fil);
        return XST_FAILURE;
    }

    Nes_2_Header_t header;
    ines_parse_header(header_buffer, &header);
    ines_print_header(header);

/*
    UINT total = 0;
    do {
        res = f_read(&fil, buffer, BUFFER_SIZE, &br);
        if (res != FR_OK) {
            print("ERROR: read failed\r\n");
            f_close(&fil);
            return XST_FAILURE;
        }
        total += br;
    } while (br == BUFFER_SIZE);

    f_close(&fil);

    // Just print total bytes read as a simple verification
    xil_printf("Total bytes read: %u\r\n", total);
    print("Done.\r\n");
*/
    return XST_SUCCESS;
}