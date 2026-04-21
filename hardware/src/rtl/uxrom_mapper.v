`timescale 1ns / 1ps

module uxrom_mapper #(
    parameter integer BRAM_PRG_ROM_DEPTH = 8192,
    parameter integer BRAM_CHR_ROM_DEPTH = 8192
) (
    // verilog_format: off
    // cartridge_rtl_v_1_1 interface (slave)
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE PPU_DATA"   *) inout  [ 7:0] cartridge_ppu_d,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE PPU_ADDR"   *) input  [12:0] cartridge_ppu_a,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE PPU_A13_N"  *) input  cartridge_ppu_a13_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE PPU_WR_N"   *) input  cartridge_ppu_wr_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE PPU_RD_N"   *) input  cartridge_ppu_rd_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE CPU_DATA"   *) inout  [ 7:0] cartridge_cpu_d,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE CPU_ADDR"   *) input  [14:0] cartridge_cpu_a,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE CPU_RW"     *) input  cartridge_cpu_rw,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE M2"         *) input  cartridge_m2,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE SYSTEM_CLK" *) input  cartridge_system_clk,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE ROMSEL_N"   *) input  cartridge_romsel_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE IRQ_N"      *) output cartridge_irq_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE CIRAM_CE_N" *) output cartridge_ciram_ce_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE CIRAM_A10"  *) output cartridge_ciram_a10,

    // bram_rtl_v_1_0 (master)
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG_ROM ADDR" *) output [$clog2(BRAM_PRG_ROM_DEPTH)-1:0] bram_prg_rom_addr,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG_ROM DIN"  *) output [31:0] bram_prg_rom_din,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG_ROM DOUT" *) input  [31:0] bram_prg_rom_dout,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG_ROM CLK"  *) output bram_prg_rom_clk,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG_ROM EN"   *) output bram_prg_rom_en,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG_ROM RST"  *) output bram_prg_rom_rst,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG_ROM WE"   *) output [3:0] bram_prg_rom_we,

    // bram_rtl_v_1_0 (master)
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_CHR_ROM ADDR" *) output [$clog2(BRAM_CHR_ROM_DEPTH)-1:0] bram_chr_rom_addr,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_CHR_ROM DIN"  *) output [31:0] bram_chr_rom_din,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_CHR_ROM DOUT" *) input  [31:0] bram_chr_rom_dout,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_CHR_ROM CLK"  *) output bram_chr_rom_clk,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_CHR_ROM EN"   *) output bram_chr_rom_en,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_CHR_ROM RST"  *) output bram_chr_rom_rst,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_CHR_ROM WE"   *) output [3:0] bram_chr_rom_we,
    // verilog_format: on

    output [7:0] cpu_d_out,
    output [7:0] ppu_d_out,
    input aclk,
    input arst,
    input en,
    output cpu_d_dir,
    output ppu_d_dir,

    input nametable_arrangement,  // 0: horizontal, 1: vertical
    input bank_size // 0: 128KiB 1: 256KiB
);

//Bus Direction
  wire cpu_d_tx_en = ~cartridge_romsel_n & cartridge_cpu_rw;
  wire ppu_d_tx_en = ~cartridge_ppu_rd_n & cartridge_ppu_a13_n;

  wire [7:0] cpu_d_in = cartridge_cpu_d;
  wire [7:0] ppu_d_in = cartridge_ppu_d;
  assign cartridge_cpu_d = cpu_d_tx_en ? cpu_d_out : 8'hzz;
  assign cartridge_ppu_d = ppu_d_tx_en ? ppu_d_out : 8'hzz;

  // assumed dir A to B is the direction from NES to cartridge
  assign cpu_d_dir = ~cpu_d_tx_en;
  assign ppu_d_dir = ~ppu_d_tx_en;

  // PRG ROM MEMORY
  wire [ 1:0] prg_byte_offset = cartridge_cpu_a[1:0];
  wire [ 7:0] prg_target_byte = bram_prg_rom_dout >> (prg_byte_offset * 8);

//Banking

  reg [7:0] bank_select;

  always @(negedge cartridge_m2) begin
    if (~cartridge_romsel_n & ~cartridge_cpu_rw) bank_select <= cpu_d_in;
  end

  wire [3:0] fixed_bank    = bank_size ? 4'b0111 : 4'b1111;
  wire [3:0] selected_bank = cartridge_cpu_a[13] ? fixed_bank : bank_select[3:0];
  wire [17:0] prg_word_addr = {selected_bank, cartridge_cpu_a[13:0]}; // 4 + 14 = 18

//Offsets
  wire [1:0] prg_byte_offset = cartridge_cpu_a[1:0];
  wire [7:0] prg_target_byte = bram_prg_rom_dout >> (prg_byte_offset * 8);

  assign bram_prg_rom_clk = aclk;
  assign bram_prg_rom_rst = 0;
  assign bram_prg_rom_en = en;
  assign bram_prg_rom_we = 0;
  assign bram_prg_rom_din = 0;

  assign cpu_d_out = prg_target_byte;

  // CHR ROM MEMORY
  wire [ 1:0] chr_byte_offset = cartridge_ppu_a[1:0];
  wire [ 7:0] chr_target_byte = bram_chr_rom_dout >> (chr_byte_offset * 8);

  assign bram_chr_rom_addr = cartridge_ppu_a;
  assign bram_chr_rom_clk = aclk;
  assign bram_chr_rom_rst = 0;
  assign bram_chr_rom_en = en;
  assign bram_chr_rom_we = 0;
  assign bram_chr_rom_din = 0;

  assign ppu_d_out = chr_target_byte;

  // OTHER
  assign cartridge_irq_n = 1;
  assign cartridge_ciram_ce_n = 1;
  assign cartridge_ciram_a10 = cartridge_ppu_a13_n;
endmodule
