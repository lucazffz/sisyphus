`timescale 1ns / 1ps

module uxrom_mapper (
    // verilog_format: off
    // cartridge_rtl_v_1_1 interface (slave)
    // (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE PPU_DATA_IN"   *) input  [ 7:0] cartridge_ppu_d_in,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE PPU_DATA_OUT"  *) output [ 7:0] cartridge_ppu_d_out,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE PPU_ADDR"      *) input  [13:0] cartridge_ppu_a,
    // (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE PPU_WR_N"      *) input  cartridge_ppu_wr_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE PPU_RD_N"      *) input  cartridge_ppu_rd_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE CPU_DATA_IN"   *) input  [ 7:0] cartridge_cpu_d_in,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE CPU_DATA_OUT"  *) output [ 7:0] cartridge_cpu_d_out,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE CPU_ADDR"      *) input  [14:0] cartridge_cpu_a,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE CPU_RW"        *) input  cartridge_cpu_rw,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE M2"            *) input  cartridge_m2,
    // (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE SYSTEM_CLK"    *) input  cartridge_system_clk,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE ROMSEL_N"      *) input  cartridge_romsel_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE IRQ_N"         *) output cartridge_irq_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE CIRAM_CE_N"    *) output cartridge_ciram_ce_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.0 S_CARTRIDGE CIRAM_A10"     *) output cartridge_ciram_a10,

    // bram_rtl_v_1_0 (master)
    (* X_INTERFACE_MODE = "master"                                              *)
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG_ROM ADDR" *) output [18:0] bram_prg_rom_addr,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG_ROM DIN"  *) output [31:0] bram_prg_rom_din,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG_ROM DOUT" *) input  [31:0] bram_prg_rom_dout,
    // (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG_ROM CLK"  *) output bram_prg_rom_clk,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG_ROM EN"   *) output bram_prg_rom_en,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG_ROM RST"  *) output bram_prg_rom_rst,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG_ROM WE"   *) output [3:0] bram_prg_rom_we,

    // bram_rtl_v_1_0 (master)
    (* X_INTERFACE_MODE = "master"                                              *)
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_CHR_ROM ADDR" *) output [12:0] bram_chr_rom_addr,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_CHR_ROM DIN"  *) output [31:0] bram_chr_rom_din,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_CHR_ROM DOUT" *) input  [31:0] bram_chr_rom_dout,
    // (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_CHR_ROM CLK"  *) output bram_chr_rom_clk,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_CHR_ROM EN"   *) output bram_chr_rom_en,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_CHR_ROM RST"  *) output bram_chr_rom_rst,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_CHR_ROM WE"   *) output [3:0] bram_chr_rom_we,
    // verilog_format: on

    input  en,
    output cpu_d_tx_en,
    output ppu_d_tx_en,

    input nametable_arrangement_sel,  // 0: horizontal, 1: vertical
    input [2:0] prg_size_sel  // 2^n * 16 KiB 
);

  // bus Direction
  assign cpu_d_tx_en = ~cartridge_romsel_n & cartridge_cpu_rw;
  assign ppu_d_tx_en = ~cartridge_ppu_rd_n & ~cartridge_ppu_a[13];

  // banking
  reg [4:0] bank_select;

  always @(posedge cartridge_m2) begin
    if (~cartridge_romsel_n & ~cartridge_cpu_rw) bank_select <= cartridge_cpu_d_in[4:0];
  end

  reg [4:0] fixed_bank;
  always @(*) begin
    fixed_bank = (1 << prg_size_sel) - 1;
  end

  wire [4:0] selected_bank = cartridge_cpu_a[14] ? fixed_bank : bank_select[4:0];

  // offsets
  wire [1:0] prg_byte_offset = cartridge_cpu_a[1:0];
  wire [7:0] prg_target_byte = bram_prg_rom_dout >> (prg_byte_offset * 8);

  assign bram_prg_rom_addr = {selected_bank, cartridge_cpu_a[13:0]};  // 5 + 14 = 19
  // assign bram_prg_rom_clk = aclk;
  assign bram_prg_rom_rst = 0;
  assign bram_prg_rom_en = en;
  assign bram_prg_rom_we = 0;
  assign bram_prg_rom_din = 0;

  assign cartridge_cpu_d_out = prg_target_byte;

  // CHR ROM MEMORY
  wire [1:0] chr_byte_offset = cartridge_ppu_a[1:0];
  wire [7:0] chr_target_byte = bram_chr_rom_dout >> (chr_byte_offset * 8);

  assign bram_chr_rom_addr = cartridge_ppu_a[12:0];
  // assign bram_chr_rom_clk = aclk;
  assign bram_chr_rom_rst = 0;
  assign bram_chr_rom_en = en;
  assign bram_chr_rom_we = 0;
  assign bram_chr_rom_din = 0;

  assign cartridge_ppu_d_out = chr_target_byte;

  // other
  assign cartridge_irq_n = 1;
  assign cartridge_ciram_ce_n = ~cartridge_ppu_a[13];
  assign cartridge_ciram_a10 = nametable_arrangement_sel ? cartridge_ppu_a[10] : cartridge_ppu_a[11];
endmodule
