# Sisyphus

A flash cartridge prototype for the Nintendo Entertainment System (NES) using FPGA-based hardware emulation. Sisyphus plugs into the NES cartridge slot and replaces a standard game cartridge, executing NES 2.0 ROM files loaded from an SD card.

![Sisyphus physical assembly](images/sisyphus-physical-connection.png)

The system runs on a **Digilent ZedBoard** (AMD Zynq-7000 SoC), which combines an ARM Cortex-A9 processor with an Artix-7 FPGA on a single chip. The ARM core (PS) handles all non-timing-critical tasks — mounting the SD card, parsing ROM headers, and loading game data — while the FPGA fabric (PL) handles all real-time cartridge emulation logic.

Mapper reconfigurability is achieved via **Dynamic Function eXchange (DFX)**, which allows the PL to swap the active mapper partial bitstream at runtime without resetting the full design. Currently implemented mappers: NROM (mapper 0), UxROM (mapper 2), and SxROM/MMC1 (mapper 1). NROM has been validated on PAL hardware; UxROM and MMC1 are fully implemented but were not testable due to a hardware fault in the debug card.

| Super Mario Bros. | Ice Climber |
|:-:|:-:|
| ![Super Mario Bros. gameplay](images/super-mario-bros-gameplay.jpg) | ![Ice Climber gameplay](images/ice-climbers-gameplay.jpg) |

See [`docs/bachelors-thesis.pdf`](docs/bachelors-thesis.pdf) for the full design report.

## Prerequisites

| Tool | Version |
|------|---------|
| Xilinx Vivado | 2025.2 |
| Xilinx Vitis | 2025.2 |

Both tools must be sourced before building:

```sh
source /path/to/Xilinx/Vivado/2025.2/settings64.sh
source /path/to/Xilinx/Vitis/2025.2/settings64.sh
```

## Project Structure

```
sisyphus/
├── .env                        # Shared build configuration (board, part, CPU, etc.)
├── shared.mk                   # Shared Makefile — includes .env, defines derived paths
├── scripts/
│   └── shared.tcl              # Shared Tcl utilities: .env loader, log/warn/fatal helpers
├── hw/                         # FPGA PL design and physical hardware (see hw/README.md)
│   ├── fpga/                   # Vivado block design + RTL
│   ├── cic/                    # CIC lockout bypass firmware for ATtiny13A
│   ├── perfboard/              # Perfboard layout for SN74LVC245A level shifters
│   └── schematic/              # KiCad schematic for the interface board
├── sw/                         # ARM bare-metal software — Vitis (see sw/README.md)
├── docs/
│   └── bachelors-thesis.pdf    # Full design report
├── images/                     # Photos and screenshots
├── tests/
│   └── cc-validation/          # Clock-cycle accurate Verilog testbenches
├── sisyphus.xsa                # Hardware handoff file exported from Vivado
└── flake.nix                   # Nix development environment
```

## Build Overview

The build is split between hardware and software. Both subdirectories have their own `Makefile` and `README.md` with detailed instructions.

```sh
# 1. Build FPGA bitstream and export .xsa (hw/fpga/)
make -C hw/fpga edit          # Open block design in Vivado GUI

# 2. Build ARM software and create BOOT.BIN (sw/)
make -C sw all

# 3. Program board and run
make -C sw run
```

See [`hw/README.md`](hw/README.md) and [`sw/README.md`](sw/README.md) for the full build flows.
