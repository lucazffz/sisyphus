#include <assert.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/stat.h>

typedef struct {
    enum File_Format {
        FORMAT_INES,
        FORMAT_NES_2
    } format;

    uint64_t prg_rom_size; // header[4]
    uint64_t chr_rom_size; // header[5]
    uint64_t prg_ram_size;
    uint64_t prg_nvram_size; // header[10]
    uint64_t chr_ram_size;
    uint64_t chr_nvram_size; // header[11]

    enum Mirroring {
        MIRRORING_HORIZONTAL,
        MIRRORING_VERTICAL
    } mirroring;

    bool battery;
    bool trainer;
    uint8_t alternate_nametable; // header[6]

    enum Console_Type {
        CONSOLE_NES_FAMICOM,
        CONSOLE_VS_UNISYSTEM,
        CONSOLE_PLAYCHOICE_10,
        CONSOLE_EXTENDED
    } console_type; // lower 2 bits of header[7]

    uint8_t ines_2_identifier; // header[7]

    uint16_t mapper;   // upper 4 bits are submapper, lower 12 bits are mapper number. (header[6-8])
    uint8_t submapper; // upper 4 bits of header[8]

    enum Timing_Mode {
        TIMING_NTSC,
        TIMING_PAL,
        TIMING_MULTIPLE_REGION,
        TIMING_DENDY,
        TIMING_UNDEFINED
    } timing_mode; // lower 2 bits of header[12]

    uint8_t console_type_data;        // header[13] vs. system type or extended console type.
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

bool ines_parse_bytes(uint8_t bytes[], Nes_2_t* nes) {
    Nes_2_Header_t header = {};
    // Header is 16 bytes, trainer is 512 bytes if present,
    // then PRG ROM starts.
    uint16_t prg_rom_offset = 16;

    if (bytes[0] == 'N' && bytes[1] == 'E' && bytes[2] == 'S' && bytes[3] == 0x1A) {
        if ((bytes[7] & 0x0C) == 0x08) {
            header.format = FORMAT_NES_2;
        } else {
            header.format = FORMAT_INES;
        }
    } else {
        return false;
    }

    // assignments for flags 6
    if (bytes[6] & 0x01) {
        header.mirroring = MIRRORING_VERTICAL;
    } else {
        header.mirroring = MIRRORING_HORIZONTAL;
    }

    header.battery = (bytes[6] & 0x02) >> 1;
    header.alternate_nametable = (bytes[6] & 0x08) >> 3;

    if (bytes[6] & 0x04) {
        header.trainer = true;
        prg_rom_offset += 512; // Trainer is 512 bytes
    }

    switch (bytes[7] & 0x03) { // lower 2 bits of header[7] NOLINT
    case 0x00:                 // NES/Famicom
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

    header.ines_2_identifier = (bytes[7] & 0x0C) >> 2; // lower 2 bits of header[7]

    // IDFK how to calculate PRG ROM and CHR ROM sizes for iNES 2.0,
    // but this is what the spec says. For iNES 1.0, it's just the value in
    // the header multiplied by the block size (16 KB for PRG, 8 KB for CHR).
    uint8_t prg_rom_size_lsb = bytes[4];
    uint8_t chr_rom_size_lsb = bytes[5];

    if (header.format == FORMAT_NES_2) {
        uint8_t prg_rom_size_msb = bytes[9] & 0x0F; // lower 4 bits of header[9]
        if (prg_rom_size_msb == 0x0F) {
            uint32_t exponent = (prg_rom_size_lsb & 0xFC) >> 2;
            uint64_t multiplier = ((prg_rom_size_lsb & 0x03) * 2) + 1;
            header.prg_rom_size = multiplier * (1 << exponent);
        } else {
            header.prg_rom_size = (uint64_t)((prg_rom_size_msb << 8) | prg_rom_size_lsb) * 16 * 1024;
        }

        uint32_t chr_rom_size_msb = (bytes[9] & 0xF0) >> 4; // upper 4 bits of header[9]
        if (chr_rom_size_msb == 0x0F) {
            uint32_t exponent = (chr_rom_size_lsb & 0xFC) >> 2;
            uint64_t multiplier = ((chr_rom_size_lsb & 0x03) * 2) + 1;
            header.chr_rom_size = multiplier * (1 << exponent);
        } else {
            header.chr_rom_size = (uint64_t)((chr_rom_size_msb << 8) | chr_rom_size_lsb) * 8 * 1024;
        }
    }

    if (header.format == FORMAT_INES) {
        header.prg_rom_size = (uint64_t)(prg_rom_size_lsb) * 16 * 1024;
        header.chr_rom_size = (uint64_t)(chr_rom_size_lsb) * 8 * 1024;
    }

    header.mapper =
        (bytes[6] >> 4) |
        (bytes[7] & 0xF0) |
        ((bytes[8] & 0x0F) << 8);              // Mapper number is spread across header[6-8]
    header.submapper = (bytes[8] & 0xF0) >> 4; // Submapper is upper 4 bits of header[8]

    // PRG RAM and NVRAM sizes are calculated based on the value in header[10].
    // If the value is 0, there is no RAM. Otherwise, the size is 64 bytes
    // shifted left by (value - 1).
    if ((bytes[10] & 0x0F) == 0) {
        header.prg_ram_size = 0;
    } else {
        // PRG RAM size is 64 bytes shifted left by value
        header.prg_ram_size = 64 << (bytes[10] & 0x0F);
    }
    if ((bytes[10] & 0xF0) == 0) {
        header.prg_nvram_size = 0;
    } else {
        // PRG NVRAM size is 64 bytes shifted left by (value - 1)
        header.prg_nvram_size = 64 << ((bytes[10] & 0xF0) >> 4);
    }
    // CHR RAM and NVRAM sizes are calculated based on the value in header[11].
    // If the value is 0, there is no RAM. Otherwise, the size is 64 bytes
    // shifted left by (value - 1).
    if ((bytes[11] & 0x0F) == 0) {
        header.chr_ram_size = 0;
    } else {
        // CHR RAM size is 64 bytes shifted left by value
        header.chr_ram_size = 64 << (bytes[11] & 0x0F);
    }

    if ((bytes[11] & 0xF0) == 0) {
        header.chr_nvram_size = 0;
    } else {
        // CHR NVRAM size is 64 bytes shifted left by (value - 1)
        header.chr_nvram_size = 64 << ((bytes[11] & 0xF0) >> 4);
    }

    if (header.format == FORMAT_INES) {
        header.timing_mode = TIMING_UNDEFINED;
    } else {
        switch (bytes[12] & 0x03) { // lower 2 bits of header[12] NOLINT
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

    header.console_type_data = bytes[13]; // header[13] vs. system type or extended console type.
    header.misc_rom = bytes[14];
    header.default_expansion_device = bytes[15];

    uint32_t chr_rom_offset = prg_rom_offset + header.prg_rom_size;

    nes->header = header;
    // Trainer starts immediately after the header if present.
    nes->trainer = header.trainer ? &bytes[16] : NULL;
    nes->prg_rom = &bytes[prg_rom_offset];
    nes->chr_rom = &bytes[chr_rom_offset];

    return true;
}

uint64_t ines_get_file_size(const char* filepath) {
    struct stat st;
    // note that stat is platform specific, therefore,
    // maybe switch to another method
    if (stat(filepath, &st) == 0) {
        return (uint64_t)st.st_size;
    }

    return 0;
}

void ines_print_header(Nes_2_Header_t header) {
    printf("File format: %d\n", header.format);
    printf("CHR ROM size: %lu\n", header.chr_rom_size);
    printf("PRG ROM size: %lu\n", header.prg_rom_size);
    printf("CHR RAM size: %lu\n", header.chr_ram_size);
    printf("PRG RAM size: %lu\n", header.prg_ram_size);
    printf("CHR NVRAM size: %lu\n", header.chr_nvram_size);
    printf("PRG NVRAM size: %lu\n", header.prg_nvram_size);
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

int main(int argc, char** argv) {
    if (argc < 2) {
        printf("Must pass ROM filepath");
        return 1;
    }

    char* filepath = argv[1];
    FILE* file = fopen(filepath, "rb");
    if (file == NULL) {
        printf("File not found");
        return 1;
    }

    uint64_t size = ines_get_file_size(filepath);
    uint8_t* buf = malloc(size);
    assert(buf != NULL);

    uint32_t bytes_read = fread(buf, sizeof(uint8_t), size, file);
    assert(bytes_read == size);

    Nes_2_t nes = {};
    if (ines_parse_bytes(buf, &nes)) {
        ines_print_header(nes.header);
    }

    free(buf);
    (void)fclose(file);

    return 0;
}
