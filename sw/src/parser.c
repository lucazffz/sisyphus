#include "parser.h"
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <xil_assert.h>

bool ines_parse_header_from_bytes(const uint8_t data[], Nes_2_Header_t* header) {
    // Nes_2_Header_t header;

    header->prg_rom_size = data[4];
    header->chr_rom_size = data[5];
    header->prg_rom_size_msb = data[9] & 0x0F;        // lower 4 bits of header[9]
    header->chr_rom_size_msb = (data[9] & 0xF0) >> 4; // upper 4 bits of header[9]

    // uint32_t prg_rom_base_address = 16; // Header is 16 bytes, trainer is 512 bytes if present, then PRG ROM starts.

    if (data[0] == 'N' && data[1] == 'E' && data[2] == 'S' && data[3] == 0x1A) {
        if ((data[7] & 0x0C) == 0x08) {
            header->format = FORMAT_NES_2;
        } else {
            header->format = FORMAT_INES;
        }
    } else {
        return false;
    }
    // assignments for flags 6
    if (data[6] & 0x01) {
        header->mirroring = MIRRORING_VERTICAL;
    } else {
        header->mirroring = MIRRORING_HORIZONTAL;
    }
    header->battery = (data[6] & 0x02) >> 1;
    header->alternate_nametable = (data[6] & 0x08) >> 3;
    if (data[6] & 0x04) {
        header->trainer = 1;
        // prg_rom_base_address += 512; // Trainer is 512 bytes
    } else {
        header->trainer = 0;
    }
    // uint16_t prg_rom_size = 0;
    // uint16_t chr_rom_size = 0;

    switch (data[7] & 0x03) { // lower 2 bits of header[7]
    case 0x00:                // NES/Famicom
        header->console_type = CONSOLE_NES_FAMICOM;
        break;
    case 0x01: // VS Unisystem
        header->console_type = CONSOLE_VS_UNISYSTEM;
        break;
    case 0x02: // PlayChoice 10
        header->console_type = CONSOLE_PLAYCHOICE_10;
        break;
    case 0x03: // Extended Console Type
        header->console_type = CONSOLE_EXTENDED;
        break;
    default:
        Xil_AssertNonvoidAlways();
    }
    header->ines_2_identifier = (data[7] & 0x0C) >> 2; // bits 2,3 of header[7]

    // IDFK how to calculate PRG ROM and CHR ROM sizes for NES 2.0, but this is what the spec says. For iNES, it's just the value in the header multiplied by the block size (16 KB for PRG, 8 KB for CHR).
    if (header->format == FORMAT_INES) {
        header->prg_rom_size *= 16 * 1024;
        header->chr_rom_size *= 8 * 1024;
    } else if (header->format == FORMAT_NES_2) {
        if (header->prg_rom_size_msb == 0x0F) {
            uint32_t exponent = (header->prg_rom_size & 0xFC) >> 2;
            uint32_t multiplier = ((header->prg_rom_size & 0x03) * 2) + 1;
            header->prg_rom_size = multiplier * ((uint32_t)1 << exponent);
        } else {
            header->prg_rom_size = (header->prg_rom_size_msb << 8) | header->prg_rom_size;
            header->prg_rom_size *= 16 * 1024;
        }
        if (header->chr_rom_size_msb == 0x0F) {
            uint32_t exponent = (header->chr_rom_size & 0xFC) >> 2;
            uint32_t multiplier = ((header->chr_rom_size & 0x03) * 2) + 1;
            header->chr_rom_size = multiplier * ((uint32_t)1 << exponent);
        } else {
            header->chr_rom_size = (header->chr_rom_size_msb << 8) | header->chr_rom_size;
            header->chr_rom_size *= 8 * 1024;
        }
    }

    header->mapper =
        (data[6] >> 4) |
        (data[7] & 0xF0) |
        ((data[8] & 0x0F) << 8);               // Mapper number is spread across header[6-8]
    header->submapper = (data[8] & 0xF0) >> 4; // Submapper is upper 4 bits of header[8]

    // uint32_t chr_rom_base_address = prg_rom_base_address + prg_rom_size;

    // PRG RAM and NVRAM sizes are calculated based on the value in header[10]. If the value is 0, there is no RAM. Otherwise, the size is 64 bytes shifted left by (value - 1).
    if ((data[10] & 0x0F) == 0) {
        header->prg_ram_size = 0;
    } else {
        header->prg_ram_size = 64 << (data[10] & 0x0F); // PRG RAM size is 64 bytes shifted left by value
    }
    if ((data[10] & 0xF0) == 0) {
        header->prg_nvram_size = 0;
    } else {
        header->prg_nvram_size = 64 << ((data[10] & 0xF0) >> 4); // PRG NVRAM size is 64 bytes shifted left by value
    }

    // CHR RAM and NVRAM sizes are calculated based on the value in header[11]. If the value is 0, there is no RAM. Otherwise, the size is 64 bytes shifted left by (value - 1).
    if ((data[11] & 0x0F) == 0) {
        header->chr_ram_size = 0;
    } else {
        header->chr_ram_size = 64 << (data[11] & 0x0F); // CHR RAM size is 64 bytes shifted left by value
    }

    if ((data[11] & 0xF0) == 0) {
        header->chr_nvram_size = 0;
    } else {
        header->chr_nvram_size = 64 << ((data[11] & 0xF0) >> 4); // CHR NVRAM size is 64 bytes shifted left by (value - 1)
    }

    if (header->format == FORMAT_INES) {
        header->timing_mode = TIMING_UNDEFINED;
    } else {
        switch (data[12] & 0x03) { // lower 2 bits of header[12]
        case 0x00:
            header->timing_mode = TIMING_NTSC;
            break;
        case 0x01:
            header->timing_mode = TIMING_PAL;
            break;
        case 0x02:
            header->timing_mode = TIMING_MULTIPLE_REGION;
            break;
        case 0x03:
            header->timing_mode = TIMING_DENDY;
            break;
        default:
            Xil_AssertNonvoidAlways();
        }
    }
    header->console_type_data = data[13]; // header[13] vs. system type or extended console type.
    header->misc_rom = data[14];
    header->default_expansion_device = data[15];

    return true;
}

bool ines_parse_data(uint8_t data[], Nes_2_Header_t* header, Nes_2_t* nes) {
    nes->header = *header;
    nes->trainer = header->trainer ? &data[0] : NULL; // Trainer starts immediately after the header if present.
    uint32_t prg_rom_base_address = 0;
    if (header->trainer) {
        prg_rom_base_address += 512;
    }
    uint32_t chr_rom_base_address = prg_rom_base_address + header->prg_rom_size;
    nes->prg_rom = &data[prg_rom_base_address];
    nes->chr_rom = &data[chr_rom_base_address];
    return true;
}

// // Function for finding the size of the file for memory allocation.
// long int ines_find_size(char file_name[]) {
//     // opening the file in read mode
//     FILE* fp = fopen(file_name, "r");

//     // checking if the file exist or not
//     if (fp == NULL) {
//         printf("File Not Found!\n");
//         return -1;
//     }

//     fseek(fp, 0L, SEEK_END);

//     // calculating the size of the file
//     long int res = ftell(fp);

//     // closing the file
//     fclose(fp);

//     return res;
// }

// function for printing header information.
void ines_print_header(Nes_2_Header_t header) {
    switch (header.format) {
    case FORMAT_INES:
        printf("Format: iNES\n");
        break;
    case FORMAT_NES_2:
        printf("Format: NES 2.0\n");
        break;
    default:
        printf("Format: Unknown\n");
        break;
    }
    printf("PRG ROM Size: %lu bytes\n", header.prg_rom_size);
    printf("CHR ROM Size: %lu bytes\n", header.chr_rom_size);
    printf("Mapper Number: %d\n", header.mapper);
    printf("Submapper Number: %d\n", header.submapper);
    printf("Mirroring: %s\n", header.mirroring == MIRRORING_VERTICAL ? "Vertical" : "Horizontal");
    printf("Battery-backed RAM: %s\n", header.battery ? "Yes" : "No");
    printf("Trainer Present: %s\n", header.trainer ? "Yes" : "No");
    printf("Console Type: ");
    switch (header.console_type) {
    case CONSOLE_NES_FAMICOM:
        printf("NES/Famicom\n");
        break;
    case CONSOLE_VS_UNISYSTEM:
        printf("VS Unisystem\n");
        break;
    case CONSOLE_PLAYCHOICE_10:
        printf("PlayChoice 10\n");
        break;
    case CONSOLE_EXTENDED:
        printf("Extended Console Type\n");
        break;
    }
    printf("Timing Mode: ");
    switch (header.timing_mode) {
    case TIMING_NTSC:
        printf("NTSC\n");
        break;
    case TIMING_PAL:
        printf("PAL\n");
        break;
    case TIMING_MULTIPLE_REGION:
        printf("Multiple Region\n");
        break;
    case TIMING_DENDY:
        printf("Dendy\n");
        break;
    case TIMING_UNDEFINED:
        printf("Undefined\n");
        break;
    default:
        printf("Unknown\n");
        break;
    }
}
