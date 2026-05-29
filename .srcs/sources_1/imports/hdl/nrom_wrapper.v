//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
//Date        : Thu May 28 23:43:47 2026
//Host        : desktop running 64-bit unknown
//Command     : generate_target nrom_wrapper.bd
//Design      : nrom_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module nrom_wrapper
   (BRAM_CHR_MEM_addr,
    BRAM_CHR_MEM_din,
    BRAM_CHR_MEM_dout,
    BRAM_CHR_MEM_en,
    BRAM_CHR_MEM_rst,
    BRAM_CHR_MEM_we,
    BRAM_PRG_MEM_addr,
    BRAM_PRG_MEM_din,
    BRAM_PRG_MEM_dout,
    BRAM_PRG_MEM_en,
    BRAM_PRG_MEM_rst,
    BRAM_PRG_MEM_we,
    S_AXI_CTRL_araddr,
    S_AXI_CTRL_arprot,
    S_AXI_CTRL_arready,
    S_AXI_CTRL_arvalid,
    S_AXI_CTRL_awaddr,
    S_AXI_CTRL_awprot,
    S_AXI_CTRL_awready,
    S_AXI_CTRL_awvalid,
    S_AXI_CTRL_bready,
    S_AXI_CTRL_bresp,
    S_AXI_CTRL_bvalid,
    S_AXI_CTRL_rdata,
    S_AXI_CTRL_rready,
    S_AXI_CTRL_rresp,
    S_AXI_CTRL_rvalid,
    S_AXI_CTRL_wdata,
    S_AXI_CTRL_wready,
    S_AXI_CTRL_wstrb,
    S_AXI_CTRL_wvalid,
    S_CARTRIDGE_ciram_a10,
    S_CARTRIDGE_ciram_ce_n,
    S_CARTRIDGE_cpu_addr,
    S_CARTRIDGE_cpu_data_out,
    S_CARTRIDGE_cpu_rw,
    S_CARTRIDGE_irq_n,
    S_CARTRIDGE_ppu_addr,
    S_CARTRIDGE_ppu_data_out,
    S_CARTRIDGE_ppu_rd_n,
    S_CARTRIDGE_romsel_n,
    aresetn,
    clk,
    id);
  output [12:0]BRAM_CHR_MEM_addr;
  output [31:0]BRAM_CHR_MEM_din;
  input [31:0]BRAM_CHR_MEM_dout;
  output BRAM_CHR_MEM_en;
  output BRAM_CHR_MEM_rst;
  output [3:0]BRAM_CHR_MEM_we;
  output [14:0]BRAM_PRG_MEM_addr;
  output [31:0]BRAM_PRG_MEM_din;
  input [31:0]BRAM_PRG_MEM_dout;
  output BRAM_PRG_MEM_en;
  output BRAM_PRG_MEM_rst;
  output [3:0]BRAM_PRG_MEM_we;
  input [3:0]S_AXI_CTRL_araddr;
  input [2:0]S_AXI_CTRL_arprot;
  output S_AXI_CTRL_arready;
  input S_AXI_CTRL_arvalid;
  input [3:0]S_AXI_CTRL_awaddr;
  input [2:0]S_AXI_CTRL_awprot;
  output S_AXI_CTRL_awready;
  input S_AXI_CTRL_awvalid;
  input S_AXI_CTRL_bready;
  output [1:0]S_AXI_CTRL_bresp;
  output S_AXI_CTRL_bvalid;
  output [31:0]S_AXI_CTRL_rdata;
  input S_AXI_CTRL_rready;
  output [1:0]S_AXI_CTRL_rresp;
  output S_AXI_CTRL_rvalid;
  input [31:0]S_AXI_CTRL_wdata;
  output S_AXI_CTRL_wready;
  input [3:0]S_AXI_CTRL_wstrb;
  input S_AXI_CTRL_wvalid;
  output S_CARTRIDGE_ciram_a10;
  output S_CARTRIDGE_ciram_ce_n;
  input [14:0]S_CARTRIDGE_cpu_addr;
  output [7:0]S_CARTRIDGE_cpu_data_out;
  input S_CARTRIDGE_cpu_rw;
  output S_CARTRIDGE_irq_n;
  input [13:0]S_CARTRIDGE_ppu_addr;
  output [7:0]S_CARTRIDGE_ppu_data_out;
  input S_CARTRIDGE_ppu_rd_n;
  input S_CARTRIDGE_romsel_n;
  input aresetn;
  input clk;
  output [7:0]id;

  wire [12:0]BRAM_CHR_MEM_addr;
  wire [31:0]BRAM_CHR_MEM_din;
  wire [31:0]BRAM_CHR_MEM_dout;
  wire BRAM_CHR_MEM_en;
  wire BRAM_CHR_MEM_rst;
  wire [3:0]BRAM_CHR_MEM_we;
  wire [14:0]BRAM_PRG_MEM_addr;
  wire [31:0]BRAM_PRG_MEM_din;
  wire [31:0]BRAM_PRG_MEM_dout;
  wire BRAM_PRG_MEM_en;
  wire BRAM_PRG_MEM_rst;
  wire [3:0]BRAM_PRG_MEM_we;
  wire [3:0]S_AXI_CTRL_araddr;
  wire [2:0]S_AXI_CTRL_arprot;
  wire S_AXI_CTRL_arready;
  wire S_AXI_CTRL_arvalid;
  wire [3:0]S_AXI_CTRL_awaddr;
  wire [2:0]S_AXI_CTRL_awprot;
  wire S_AXI_CTRL_awready;
  wire S_AXI_CTRL_awvalid;
  wire S_AXI_CTRL_bready;
  wire [1:0]S_AXI_CTRL_bresp;
  wire S_AXI_CTRL_bvalid;
  wire [31:0]S_AXI_CTRL_rdata;
  wire S_AXI_CTRL_rready;
  wire [1:0]S_AXI_CTRL_rresp;
  wire S_AXI_CTRL_rvalid;
  wire [31:0]S_AXI_CTRL_wdata;
  wire S_AXI_CTRL_wready;
  wire [3:0]S_AXI_CTRL_wstrb;
  wire S_AXI_CTRL_wvalid;
  wire S_CARTRIDGE_ciram_a10;
  wire S_CARTRIDGE_ciram_ce_n;
  wire [14:0]S_CARTRIDGE_cpu_addr;
  wire [7:0]S_CARTRIDGE_cpu_data_out;
  wire S_CARTRIDGE_cpu_rw;
  wire S_CARTRIDGE_irq_n;
  wire [13:0]S_CARTRIDGE_ppu_addr;
  wire [7:0]S_CARTRIDGE_ppu_data_out;
  wire S_CARTRIDGE_ppu_rd_n;
  wire S_CARTRIDGE_romsel_n;
  wire aresetn;
  wire clk;
  wire [7:0]id;

  nrom nrom_i
       (.BRAM_CHR_MEM_addr(BRAM_CHR_MEM_addr),
        .BRAM_CHR_MEM_din(BRAM_CHR_MEM_din),
        .BRAM_CHR_MEM_dout(BRAM_CHR_MEM_dout),
        .BRAM_CHR_MEM_en(BRAM_CHR_MEM_en),
        .BRAM_CHR_MEM_rst(BRAM_CHR_MEM_rst),
        .BRAM_CHR_MEM_we(BRAM_CHR_MEM_we),
        .BRAM_PRG_MEM_addr(BRAM_PRG_MEM_addr),
        .BRAM_PRG_MEM_din(BRAM_PRG_MEM_din),
        .BRAM_PRG_MEM_dout(BRAM_PRG_MEM_dout),
        .BRAM_PRG_MEM_en(BRAM_PRG_MEM_en),
        .BRAM_PRG_MEM_rst(BRAM_PRG_MEM_rst),
        .BRAM_PRG_MEM_we(BRAM_PRG_MEM_we),
        .S_AXI_CTRL_araddr(S_AXI_CTRL_araddr),
        .S_AXI_CTRL_arprot(S_AXI_CTRL_arprot),
        .S_AXI_CTRL_arready(S_AXI_CTRL_arready),
        .S_AXI_CTRL_arvalid(S_AXI_CTRL_arvalid),
        .S_AXI_CTRL_awaddr(S_AXI_CTRL_awaddr),
        .S_AXI_CTRL_awprot(S_AXI_CTRL_awprot),
        .S_AXI_CTRL_awready(S_AXI_CTRL_awready),
        .S_AXI_CTRL_awvalid(S_AXI_CTRL_awvalid),
        .S_AXI_CTRL_bready(S_AXI_CTRL_bready),
        .S_AXI_CTRL_bresp(S_AXI_CTRL_bresp),
        .S_AXI_CTRL_bvalid(S_AXI_CTRL_bvalid),
        .S_AXI_CTRL_rdata(S_AXI_CTRL_rdata),
        .S_AXI_CTRL_rready(S_AXI_CTRL_rready),
        .S_AXI_CTRL_rresp(S_AXI_CTRL_rresp),
        .S_AXI_CTRL_rvalid(S_AXI_CTRL_rvalid),
        .S_AXI_CTRL_wdata(S_AXI_CTRL_wdata),
        .S_AXI_CTRL_wready(S_AXI_CTRL_wready),
        .S_AXI_CTRL_wstrb(S_AXI_CTRL_wstrb),
        .S_AXI_CTRL_wvalid(S_AXI_CTRL_wvalid),
        .S_CARTRIDGE_ciram_a10(S_CARTRIDGE_ciram_a10),
        .S_CARTRIDGE_ciram_ce_n(S_CARTRIDGE_ciram_ce_n),
        .S_CARTRIDGE_cpu_addr(S_CARTRIDGE_cpu_addr),
        .S_CARTRIDGE_cpu_data_out(S_CARTRIDGE_cpu_data_out),
        .S_CARTRIDGE_cpu_rw(S_CARTRIDGE_cpu_rw),
        .S_CARTRIDGE_irq_n(S_CARTRIDGE_irq_n),
        .S_CARTRIDGE_ppu_addr(S_CARTRIDGE_ppu_addr),
        .S_CARTRIDGE_ppu_data_out(S_CARTRIDGE_ppu_data_out),
        .S_CARTRIDGE_ppu_rd_n(S_CARTRIDGE_ppu_rd_n),
        .S_CARTRIDGE_romsel_n(S_CARTRIDGE_romsel_n),
        .aresetn(aresetn),
        .clk(clk),
        .id(id));
endmodule
