# Hardware

This directory contains everything related to the physical hardware of Sisyphus: the FPGA programmable logic design, the CIC lockout bypass firmware, the perfboard level-shifter layout, and the KiCad schematic.

## Physical Assembly

Sisyphus is built around the **Digilent ZedBoard** and its FMC LPC connector. An **AMD FMC XM105 Debug Card** is attached to the FMC connector, exposing 68 user-defined GPIO pins (LA pins) needed to interface the 56 relevant signals on the 72-pin NES cartridge connector.

![Sisyphus physical assembly](../images/sisyphus-physical-connection.png)

A hand-wired perfboard houses **SN74LVC245A** octal bus transceivers that perform 5 V TTL ↔ 3.3 V LVCMOS level translation. NES signals are downshifted to 3.3 V at the ZedBoard; ZedBoard signals are passed to the NES unchanged at 3.3 V, which is sufficient since the NES uses TTL thresholds (V_IH = 2.0 V). The board connects to the NES via a cartridge breakout board.

A separate **ATtiny13A** microcontroller on the breakout board implements the CIC lockout bypass using the open-source Krikzz implementation (see `cic/`).

## FPGA Design (`fpga/`)

The PL design is organized as two layers:

- **Static partition** — persistent across all games. Contains the processing system interface, AXI interconnect, dual-port BRAMs for PRG and CHR ROM, the synchronization/bus-control bridge module, and the DFX decoupler.
- **Reconfigurable partition (RP)** — swapped at runtime via DFX. Contains the active mapper implementation. Each mapper is a dedicated RTL module inside its own block design.

The fabric runs at **100 MHz (F_CLK)**. All NES signals are asynchronous relative to F_CLK and pass through a 2-stage flip-flop synchronizer followed by a one-cycle debounce filter before use.

### Mappers

| Mapper | Name | Status |
|--------|------|--------|
| 0 | NROM | Validated on hardware |
| 2 | UxROM | Implemented, not validated |
| 1 | SxROM (MMC1) | Implemented, not validated |

### Structure

```
hw/fpga/
├── Makefile
├── constrs/
│   ├── constraints.xdc         # General timing constraints
│   ├── floorplanning.xdc       # DFX pblock floorplan for mapper RP
│   └── io.xdc                  # FMC pin assignments
├── scripts/
│   ├── shared.tcl              # Shared Vivado project settings
│   ├── edit.tcl                # Open block design for interactive editing
│   ├── static_synth.tcl        # Synthesize static partition wrapper
│   └── mapper_rm_synth.tcl     # OOC synthesis for a single mapper RM
└── src/
    ├── bd/
    │   ├── system_top.tcl      # Top-level block design
    │   └── mappers/            # Per-mapper block designs (nrom, sxrom, uxrom)
    ├── rtl/                    # Verilog RTL modules (bridge, synchronizers, mappers)
    └── ip_repo/                # Custom AXI4-Lite IP cores (mapper config registers)
```

### Build

```sh
# Source Vivado first
source /path/to/Xilinx/Vivado/2025.2/settings64.sh

make edit          # Open block design in Vivado GUI (creates or reopens edit project)
make help          # List all targets
```

The generated `edit` project under `build/_edit_project/` is temporary and not version controlled. To persist block design changes, export the Tcl script from Vivado and place it under `src/bd/`.

Once the design is finalized in the GUI, use Vivado to synthesize, implement, and export the `.xsa` hardware handoff file to the repo root for the software build.

## CIC Lockout Bypass (`cic/`)

The NES uses a 10NES CIC chip to enforce regional lockout. The `cic/` directory contains the open-source ATtiny13A-based bypass by Krikzz. The `.hex` file is flashed to an ATtiny13A on the cartridge breakout board, which emulates the cartridge-side CIC and completes the handshake with the console's CIC, releasing the CPU and PPU reset lines.

## Schematic (`schematic/`)

KiCad schematic covering the full signal path: ZedBoard FMC → XM105 → perfboard level shifters → cartridge breakout board → NES connector.

## Perfboard Layout (`perfboard/`)

DIY layout file and PDF for the hand-wired SN74LVC245A level-shifting perfboard.
