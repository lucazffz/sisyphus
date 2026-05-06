#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

typedef struct {

    enum File_Format {

        FORMAT_INES,
        FORMAT_NES_2

    } format;
    // uint32_t magic_number; This will be done later, no need to save data. header[0-3] should be $4E $45 $53 $1A
    uint32_t prg_rom_size; // header[4]
    uint32_t chr_rom_size; // header[5]

    enum Mirroring {

        MIRRORING_HORIZONTAL,
        MIRRORING_VERTICAL

    } mirroring;

    uint8_t battery;
    uint8_t trainer;
    uint8_t alternate_nametable; // header[6]

    enum Console_Type {

        CONSOLE_NES_FAMICOM,
        CONSOLE_VS_UNISYSTEM,
        CONSOLE_PLAYCHOICE_10,
        CONSOLE_EXTENDED

    } console_type;            // lower 2 bits of header[7]
    uint8_t ines_2_identifier; // header[7]

    uint16_t mapper;   //mapper number. (header[6-8])
    uint8_t submapper; // upper 4 bits of header[8]

    uint8_t prg_rom_size_msb;
    uint8_t chr_rom_size_msb; // header[9]

    uint32_t prg_ram_size;
    uint32_t prg_nvram_size; // header[10]
    uint32_t chr_ram_size;
    uint32_t chr_nvram_size; // header[11]

    enum Timing_Mode {

        TIMING_NTSC,
        TIMING_PAL,
        TIMING_MULTIPLE_REGION,
        TIMING_DENDY,
        TIMING_UNDEFINED

    } timing_mode; // lower 2 bits of header[12]

    uint8_t console_type_data; // header[13] vs. system type or extended console type.

    uint8_t misc_rom;                 // header[14]
    uint8_t default_expansion_device; // header[15]

} Nes_2_Header_t;

typedef struct {
    Nes_2_Header_t header;
    uint8_t* trainer;
    uint8_t* prg_rom;
    uint8_t* chr_rom;
    uint8_t* misc_rom;

} Nes_2_t;

bool ines_parse_data(uint8_t data[], Nes_2_t* nes) {
    Nes_2_Header_t header;

    header.prg_rom_size = data[4];
    header.chr_rom_size = data[5];
    header.prg_rom_size_msb = data[9] & 0x0F; // lower 4 bits of header[9]
    header.chr_rom_size_msb = (data[9] & 0xF0) >> 4; // upper 4 bits of header[9]

    uint32_t prg_rom_base_address = 16; // Header is 16 bytes, trainer is 512 bytes if present, then PRG ROM starts.

    if (data[0] == 'N' && data[1] == 'E' && data[2] == 'S' && data[3] == 0x1A) {
        if ((data[7] & 0x0C) == 0x08) {
            header.format = FORMAT_NES_2;
        } else {
            header.format = FORMAT_INES;
        }
    } else {
        return false;
    }
    // assignments for flags 6
    if (data[6] & 0x01) {
        header.mirroring = MIRRORING_VERTICAL;
    } else {
        header.mirroring = MIRRORING_HORIZONTAL;
    }
    header.battery = (data[6] & 0x02) >> 1;
    header.alternate_nametable = (data[6] & 0x08) >> 3;
    if (data[6] & 0x04) {
        header.trainer = 1;
        prg_rom_base_address += 512; // Trainer is 512 bytes
    } else {
        header.trainer = 0;
    }
    uint16_t prg_rom_size = 0;
    uint16_t chr_rom_size = 0;

    switch (data[7] & 0x03) { // lower 2 bits of header[7]
    case 0x00:                // NES/Famicom
        header.console_type = CONSOLE_NES_FAMICOM;
        break;
    case 0x01: // VS Unisystem
        header.console_type = CONSOLE_VS_UNISYSTEM;
        break;
    case 0x02: // PlayChoice 10
        header.console_type = CONSOLE_PLAYCHOICE_10;
        break;
    case 0x03: // Extended Console Type
        header.console_type = CONSOLE_EXTENDED;
        break;
    }
    header.ines_2_identifier = (data[7] & 0x0C) >> 2; //bits 2,3 of header[7]

    // IDFK how to calculate PRG ROM and CHR ROM sizes for NES 2.0, but this is what the spec says. For iNES, it's just the value in the header multiplied by the block size (16 KB for PRG, 8 KB for CHR).
    if (header.format == FORMAT_INES) {
        header.prg_rom_size *= 16 * 1024;
        header.chr_rom_size *= 8 * 1024;
    } else if (header.format == FORMAT_NES_2) {
        if (header.prg_rom_size_msb == 0x0F) {
            uint32_t exponent = (header.prg_rom_size & 0xFC) >> 2;
            uint32_t multiplier = (header.prg_rom_size & 0x03) * 2 + 1;
            header.prg_rom_size = multiplier * ((uint32_t)1 << exponent);
        } else {
            header.prg_rom_size = (header.prg_rom_size_msb << 8) | header.prg_rom_size;
            header.prg_rom_size *= 16 * 1024;
        }
        if (header.chr_rom_size_msb == 0x0F) {
            uint32_t exponent = (header.chr_rom_size & 0xFC) >> 2;
            uint32_t multiplier = (header.chr_rom_size & 0x03) * 2 + 1;
            header.chr_rom_size = multiplier * ((uint32_t)1 << exponent);
        } else {
            header.chr_rom_size = (header.chr_rom_size_msb << 8) | header.chr_rom_size;
            header.chr_rom_size *= 8 * 1024;
        }
    }

    header.mapper =
    (data[6] >> 4) |
    (data[7] & 0xF0) |
    ((data[8] & 0x0F) << 8); // Mapper number is spread across header[6-8]
    header.submapper = (data[8] & 0xF0) >> 4;                                         // Submapper is upper 4 bits of header[8]

    uint32_t chr_rom_base_address = prg_rom_base_address + prg_rom_size;

    // PRG RAM and NVRAM sizes are calculated based on the value in header[10]. If the value is 0, there is no RAM. Otherwise, the size is 64 bytes shifted left by (value - 1).
    if ((data[10] & 0x0F) == 0) {
        header.prg_ram_size = 0;
    } else {
        header.prg_ram_size = 64 << (data[10] & 0x0F); // PRG RAM size is 64 bytes shifted left by value
    }
    if ((data[10] & 0xF0) == 0) {
        header.prg_nvram_size = 0;
    } else {
        header.prg_nvram_size = 64 << ((data[10] & 0xF0) >> 4); // PRG NVRAM size is 64 bytes shifted left by value
    }

    // CHR RAM and NVRAM sizes are calculated based on the value in header[11]. If the value is 0, there is no RAM. Otherwise, the size is 64 bytes shifted left by (value - 1).
    if ((data[11] & 0x0F) == 0) {
        header.chr_ram_size = 0;
    } else {
        header.chr_ram_size = 64 << (data[11] & 0x0F); // CHR RAM size is 64 bytes shifted left by value
    }

    if ((data[11] & 0xF0) == 0) {
        header.chr_nvram_size = 0;
    } else {
        header.chr_nvram_size = 64 << ((data[11] & 0xF0) >> 4); // CHR NVRAM size is 64 bytes shifted left by (value - 1)
    }

    if (header.format == FORMAT_INES) {
        header.timing_mode = TIMING_UNDEFINED;
    } else {
        switch (data[12] & 0x03) { // lower 2 bits of header[12]
        case 0x00:
            header.timing_mode = TIMING_NTSC;
            break;
        case 0x01:
            header.timing_mode = TIMING_PAL;
            break;
        case 0x02:
            header.timing_mode = TIMING_MULTIPLE_REGION;
            break;
        case 0x03:
            header.timing_mode = TIMING_DENDY;
            break;
        }
    }
    header.console_type_data = data[13]; // header[13] vs. system type or extended console type.
    header.misc_rom = data[14];
    header.default_expansion_device = data[15];

    nes->header = header;
    nes->trainer = header.trainer ? &data[16] : NULL; // Trainer starts immediately after the header if present.
    nes->prg_rom = &data[prg_rom_base_address];
    nes->chr_rom = &data[chr_rom_base_address];

    return true;
}
// Function for finding the size of the file for memory allocation.
long int ines_find_size(char file_name[]) {
    // opening the file in read mode
    FILE* fp = fopen(file_name, "r");

    // checking if the file exist or not
    if (fp == NULL) {
        printf("File Not Found!\n");
        return -1;
    }

    fseek(fp, 0L, SEEK_END);

    // calculating the size of the file
    long int res = ftell(fp);

    // closing the file
    fclose(fp);

    return res;
}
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
    printf("PRG ROM Size: %d bytes\n", (header.prg_rom_size_msb << 8 | header.prg_rom_size));
    printf("CHR ROM Size: %d bytes\n", (header.chr_rom_size_msb << 8 | header.chr_rom_size));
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

int main() {
    // initializes nes_2_t struct and allocates memory for the ROM data based on the size of the file.
    // Then it opens the file, reads its contents into the allocated memory,
    //  and calls the parsing function to fill the nes_2_t struct with the
    //  header information and pointers to the ROM data.
    //  Finally, it prints out the header information using a helper function.
    Nes_2_t nes = {0};
    FILE* file = fopen("C:\\prog\\Kandidat\\sisyphus\\Parser\\Ice Climber (USA, Europe, Korea) (En).nes", "rb");
    long size = ines_find_size("C:\\prog\\Kandidat\\sisyphus\\Parser\\Ice Climber (USA, Europe, Korea) (En).nes");
    uint8_t* data = malloc(size);

    fread(data, 1, size, file);
    fclose(file);
    ines_parse_data(data, &nes);
    ines_print_header(nes.header);
    return 0;
}
