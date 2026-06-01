#ifndef INES_H
#define INES_H

#define HEADER_SIZE 16

#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>

/* ─── Enums ─────────────────────────────────────────────────────────────── */

typedef enum {
    FORMAT_INES,
    FORMAT_NES_2
} File_Format_t;

typedef enum {
    MIRRORING_HORIZONTAL,
    MIRRORING_VERTICAL
} Mirroring_t;

typedef enum {
    CONSOLE_NES_FAMICOM,
    CONSOLE_VS_UNISYSTEM,
    CONSOLE_PLAYCHOICE_10,
    CONSOLE_EXTENDED
} Console_Type_t;

typedef enum {
    TIMING_NTSC,
    TIMING_PAL,
    TIMING_MULTIPLE_REGION,
    TIMING_DENDY,
    TIMING_UNDEFINED
} Timing_Mode_t;

/* ─── Structs ────────────────────────────────────────────────────────────── */

typedef struct {
    File_Format_t    format;
    uint32_t       prg_rom_size;       /* header[4]          */
    uint32_t       chr_rom_size;       /* header[5]          */
    Mirroring_t      mirroring;
    uint8_t        battery;
    uint8_t        trainer;
    uint8_t        alternate_nametable; /* header[6]         */
    Console_Type_t   console_type;       /* lower 2 bits of header[7] */
    uint8_t        ines_2_identifier;  /* header[7]          */
    uint16_t       mapper;             /* header[6-8]        */
    uint8_t        submapper;          /* upper 4 bits of header[8] */
    uint8_t        prg_rom_size_msb;
    uint8_t        chr_rom_size_msb;   /* header[9]          */
    uint32_t       prg_ram_size;
    uint32_t       prg_nvram_size;     /* header[10]         */
    uint32_t       chr_ram_size;
    uint32_t       chr_nvram_size;     /* header[11]         */
    Timing_Mode_t    timing_mode;        /* lower 2 bits of header[12] */
    uint8_t        console_type_data;  /* header[13]         */
    uint8_t        misc_rom;           /* header[14]         */
    uint8_t        default_expansion_device; /* header[15]   */
} Nes_2_Header_t;

typedef struct {
    Nes_2_Header_t  header;
    uint8_t*        trainer;
    uint8_t*        prg_rom;
    uint8_t*        chr_rom;
    uint8_t*        misc_rom;
} Nes_2_t;

/* ─── Function Prototypes ───────────────────────────────────────────────── */

/**
 * Parse the 16-byte iNES/NES2.0 header from a raw data buffer.
 * Returns true on success, false if the magic number is invalid.
 */
bool ines_parse_header_from_bytes(const uint8_t data[], Nes_2_Header_t* header);

/**
 * Populate a Nes_2_t struct with pointers into the raw data buffer.
 * Call ines_parse_header() first.
 */
bool ines_parse_data(uint8_t data[], Nes_2_Header_t* header, Nes_2_t* nes);

/**
 * Return the file size in bytes, or -1 if the file cannot be opened.
 */
long int ines_find_size(char file_name[]);

/**
 * Print a human-readable summary of the parsed header to stdout.
 */
void ines_print_header(Nes_2_Header_t header);

#endif /* INES_H */
