#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

typedef struct {

    enum File_Format {

        FORMAT_INES,
        FORMAT_INES_2

    } format;
    //uint32_t magic_number; This will be done later, no need to save data. header[0-3] should be $4E $45 $53 $1A
    uint8_t prg_rom_size; //header[4]
    uint8_t chr_rom_size; //header[5]

    enum Mirroring {

        MIRRORING_HORIZONTAL,
        MIRRORING_VERTICAL

    } mirroring;

    uint8_t battery;
    uint8_t trainer;
    uint8_t alternate_nametable; //header[6]
    
    uint8_t console_type;
    uint8_t ines_2_identifier; //header[7]
    
    uint16_t mapper; //upper 4 bits are submapper, lower 12 bits are mapper number. (header[6-8])

    uint8_t prg_rom_size_msb;
    uint8_t chr_rom_size_msb; //header[9]

    uint8_t prg_ram_size;
    uint8_t prg_nvram_size; //header[10]
    uint8_t chr_ram_size; 
    uint8_t chr_nvram_size; //header[11]

    uint8_t cpu_ppu_timing; //header[12]

    uint8_t type; //header[13] vs. system type or extended console type.

    uint8_t misc_rom; //header[14]
    uint8_t default_expansion_device; //header[15]

} Nes_2_Header_t;

typedef struct {
    Nes_2_Header_t header;
    uint8_t *trainer;
    uint8_t *prg_rom;
    uint8_t *chr_rom;

} Nes_2_t;

int main() {
    return 0;
}

Nes_2_t ines_parse_data(uint8_t data[]) {
    Nes_2_t nes;
    Nes_2_Header_t header;

    header.prg_rom_size = data[4];
    header.chr_rom_size = data[5];
    header.prg_rom_size_msb = data[9] & 0x0F; //lower 4 bits of header[9]
    header.chr_rom_size_msb = data[9] & 0xF0; //upper 4 bits of header[9]
    
    uint16_t prg_rom_base_address = 16; //Header is 16 bytes, trainer is 512 bytes if present, then PRG ROM starts.

    if(data[0] == 'N' && data[1] == 'E' && data[2] == 'S' && data[3]== 0x1A) {
        if (data[7] & 0x0C == 0x08) {
            header.format = FORMAT_INES_2;
        } else {
            header.format = FORMAT_INES;
        }
    } else {
        fprintf(stderr, "Invalid iNES file: Missing magic number.\n");
        exit(EXIT_FAILURE);
    }
    //functions for flags 6
    if (data[6] & 0x01) {
        header.mirroring = MIRRORING_VERTICAL;
    } else {
        header.mirroring = MIRRORING_HORIZONTAL;
    }
    header.battery = (data[6] & 0x02) >> 1;
    header.alternate_nametable = (data[6] & 0x08) >> 3;
    if (data[6] & 0x04) {
        header.trainer = 1;
        prg_rom_base_address += 512; //Trainer is 512 bytes
    } else {
        header.trainer = 0;
    }
    uint16_t prg_rom_size = 0;
    uint16_t chr_rom_size = 0;


    // IDFK how to calculate PRG ROM and CHR ROM sizes for iNES 2.0, but this is what the spec says. For iNES 1.0, it's just the value in the header multiplied by the block size (16 KB for PRG, 8 KB for CHR).
    if (header.format == FORMAT_INES) {
        prg_rom_size = header.prg_rom_size * 16 * 1024;
        chr_rom_size = header.chr_rom_size * 8 * 1024;
    } else if (header.format == FORMAT_INES_2) {
        if (header.prg_rom_size_msb == 0x0F) { 
            int exponent = (header.prg_rom_size & 0xFC) >> 2;
            int multiplier = (header.prg_rom_size & 0x03) * 2 + 1;
            prg_rom_size = multiplier * (1 << exponent);
        } else {
            prg_rom_size = (header.prg_rom_size_msb << 8) | header.prg_rom_size;
            prg_rom_size *= 16 * 1024;
        }
        if (header.chr_rom_size_msb == 0x0F) {
            int exponent = (header.chr_rom_size & 0xFC) >> 2;
            int multiplier = (header.chr_rom_size & 0x03) * 2 + 1;
            chr_rom_size = multiplier * (1 << exponent);
        } else {
            chr_rom_size = (header.chr_rom_size_msb << 8) | header.chr_rom_size;
            chr_rom_size *= 8 * 1024;
        }
    }

    header.mapper

    uint16_t chr_rom_base_address = prg_rom_base_address + prg_rom_size;

    nes.header = header;
    nes.trainer = header.trainer ? &data[16] : NULL; //Trainer starts immediately after the header if present.
    nes.prg_rom = &data[prg_rom_base_address];
    nes.chr_rom = &data[chr_rom_base_address];

return nes;
}

