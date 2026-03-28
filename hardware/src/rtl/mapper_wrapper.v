`timescale 1ns / 1ps

module mapper_wrapper #(
    parameter integer MEM_DEPTH = 8192
) (
    // cartridge_rtl_v_1_1 interface (slave)
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE PPU_DATA" *)
    inout [7:0] cartridge_ppu_d,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE PPU_ADDR" *) input [13:0] cartridge_ppu_a,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE PPU_A13_N" *) input cartridge_ppu_a13_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE PPU_WR_N" *) input cartridge_ppu_wr_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE PPU_RD_N" *) input cartridge_ppu_rd_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE CPU_DATA" *) inout [7:0] cartridge_cpu_d,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE CPU_ADDR" *) input [14:0] cartridge_cpu_a,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE CPU_RW" *) input cartridge_cpu_rw,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE M2" *) input cartridge_m2,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE SYSTEM_CLK" *) input cartridge_system_clk,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE ROMSEL_N" *) input cartridge_romsel_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE IRQ_N" *) output cartridge_irq_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE CIRAM_CE_N" *) output cartridge_ciram_ce_n,
    (* X_INTERFACE_INFO = "user:user:cartridge_rtl:1.1 CARTRIDGE CIRAM_A10" *) output cartridge_ciram_a10,

    // bram_rtl_v_1_0 (master)
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG ADDR" *)
    output [$clog2(
MEM_DEPTH
)-1:0] bram_prg_addr,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG DIN" *) output [31:0] bram_prg_din,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG DOUT" *) input [31:0] bram_prg_dout,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG CLK" *) output bram_prg_clk,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG EN" *) output bram_prg_en,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG RST" *) output bram_prg_rst,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_PRG WE" *) output [3:0] bram_prg_we,

    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_CHR ADDR" *)
    output [$clog2(
MEM_DEPTH
)-1:0] bram_chr_addr,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_CHR DIN" *) output [31:0] bram_chr_din,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_CHR DOUT" *) input [31:0] bram_chr_dout,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_CHR CLK" *) output bram_chr_clk,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_CHR EN" *) output bram_chr_en,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_CHR RST" *) output bram_chr_rst,
    (* X_INTERFACE_INFO = "xilinx.com:interface:bram_rtl:1.0 BRAM_CHR WE" *) output [3:0] bram_chr_we,
    output [7:0] temp_cpu_data,
    output [7:0] temp_ppu_data,

    input  clk,
    output cpu_data_dir,
    output ppu_data_dir
);
  // localparam ADDR_WIDTH = $clog2(MEM_DEPTH);

  // function reg [7:0] get_target_byte;
  //   input integer addr;
  //   input integer data;
  //   integer byte_offset;
  //   begin
  //     byte_offset = addr[1:0];
  //     get_target_byte = data >> (byte_offset * 8);
  //   end
  // endfunction

  // function reg [3:0] get_we_strobe;
  //   input integer addr;
  //   input reg cond;
  //   integer byte_offset;
  //   begin
  //     byte_offset   = addr[2:0];
  //     get_we_strobe = (1 << byte_offset) & {4{cond}};
  //   end
  // endfunction

  // function integer get_target_word;
  //   input integer addr;
  //   input reg [7:0] data;
  //   integer byte_offset;
  //   begin
  //     byte_offset = addr[1:0];
  //     get_target_word = {{24'b0}, data} << (byte_offset * 8);
  //   end
  // endfunction

  wire cpu_d_tx_en = ~cartridge_romsel_n & cartridge_cpu_rw;
  wire ppu_d_tx_en = ~cartridge_ppu_rd_n & cartridge_ppu_a13_n;

  // assumed dir A to B is the direction from NES to cartridge
  assign cpu_data_dir = ~cpu_d_tx_en;
  assign ppu_data_dir = ~ppu_d_tx_en;

  // PRG MEMORY
  wire [ 1:0] prg_byte_offset = cartridge_cpu_a[1:0];
  wire [ 7:0] prg_target_byte = bram_prg_dout >> (prg_byte_offset * 8);
  wire [31:0] prg_target_word = {{24'b0}, cartridge_cpu_d} << (prg_byte_offset * 8);

  assign bram_prg_addr = cartridge_cpu_a;
  assign bram_prg_clk = clk;
  assign bram_prg_rst = 0;
  assign bram_prg_en = 1;
  assign bram_prg_we = (1 << prg_byte_offset) & {4{~cartridge_cpu_rw}};
  assign bram_prg_din = !cpu_d_tx_en ? prg_target_word : 0;
  assign cartridge_cpu_d = cpu_d_tx_en ? prg_target_byte : 8'hzz;
  assign temp_cpu_data = cpu_d_tx_en ? prg_target_byte : 8'hzz;

  // CHR MEMORY
  wire [ 1:0] chr_byte_offset = cartridge_ppu_a[1:0];
  wire [ 7:0] chr_target_byte = bram_chr_dout >> (chr_byte_offset * 8);
  wire [31:0] chr_target_word = {{24'b0}, cartridge_ppu_d} << (chr_byte_offset * 8);

  assign bram_chr_addr = cartridge_ppu_a;
  assign bram_chr_clk = clk;
  assign bram_chr_rst = 0;
  assign bram_chr_en = 1;
  assign bram_chr_we = (1 << chr_byte_offset) & {4{~cartridge_ppu_wr_n}};
  assign bram_chr_din = !ppu_d_tx_en ? chr_target_word : 0;
  assign cartridge_ppu_d = ppu_d_tx_en ? chr_target_byte : 8'hzz;
  assign temp_ppu_data = ppu_d_tx_en ? chr_target_byte : 8'hzz;

  // OTHER
  assign cartridge_irq_n = 1;
  assign cartridge_ciram_ce_n = 1;
  assign cartridge_ciram_a10 = cartridge_ppu_a13_n;
endmodule
