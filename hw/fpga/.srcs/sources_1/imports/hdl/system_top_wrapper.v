//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
//Date        : Sun May 31 12:59:29 2026
//Host        : desktop running 64-bit unknown
//Command     : generate_target system_top_wrapper.bd
//Design      : system_top_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module system_top_wrapper
   (DDR_0_addr,
    DDR_0_ba,
    DDR_0_cas_n,
    DDR_0_ck_n,
    DDR_0_ck_p,
    DDR_0_cke,
    DDR_0_cs_n,
    DDR_0_dm,
    DDR_0_dq,
    DDR_0_dqs_n,
    DDR_0_dqs_p,
    DDR_0_odt,
    DDR_0_ras_n,
    DDR_0_reset_n,
    DDR_0_we_n,
    FIXED_IO_0_ddr_vrn,
    FIXED_IO_0_ddr_vrp,
    FIXED_IO_0_mio,
    FIXED_IO_0_ps_clk,
    FIXED_IO_0_ps_porb,
    FIXED_IO_0_ps_srstb,
    S_CARTRIDGE_RAW_ciram_a10,
    S_CARTRIDGE_RAW_ciram_ce_n,
    S_CARTRIDGE_RAW_cpu_addr,
    S_CARTRIDGE_RAW_cpu_data,
    S_CARTRIDGE_RAW_cpu_rw,
    S_CARTRIDGE_RAW_irq_n,
    S_CARTRIDGE_RAW_m2,
    S_CARTRIDGE_RAW_ppu_addr,
    S_CARTRIDGE_RAW_ppu_data,
    S_CARTRIDGE_RAW_ppu_rd_n,
    S_CARTRIDGE_RAW_ppu_wr_n,
    S_CARTRIDGE_RAW_romsel_n,
    S_CARTRIDGE_RAW_system_clk,
    cpu_d_dir,
    led,
    ppu_d_dir);
  inout [14:0]DDR_0_addr;
  inout [2:0]DDR_0_ba;
  inout DDR_0_cas_n;
  inout DDR_0_ck_n;
  inout DDR_0_ck_p;
  inout DDR_0_cke;
  inout DDR_0_cs_n;
  inout [3:0]DDR_0_dm;
  inout [31:0]DDR_0_dq;
  inout [3:0]DDR_0_dqs_n;
  inout [3:0]DDR_0_dqs_p;
  inout DDR_0_odt;
  inout DDR_0_ras_n;
  inout DDR_0_reset_n;
  inout DDR_0_we_n;
  inout FIXED_IO_0_ddr_vrn;
  inout FIXED_IO_0_ddr_vrp;
  inout [53:0]FIXED_IO_0_mio;
  inout FIXED_IO_0_ps_clk;
  inout FIXED_IO_0_ps_porb;
  inout FIXED_IO_0_ps_srstb;
  output S_CARTRIDGE_RAW_ciram_a10;
  output S_CARTRIDGE_RAW_ciram_ce_n;
  input [14:0]S_CARTRIDGE_RAW_cpu_addr;
  inout [7:0]S_CARTRIDGE_RAW_cpu_data;
  input S_CARTRIDGE_RAW_cpu_rw;
  output S_CARTRIDGE_RAW_irq_n;
  input S_CARTRIDGE_RAW_m2;
  input [13:0]S_CARTRIDGE_RAW_ppu_addr;
  inout [7:0]S_CARTRIDGE_RAW_ppu_data;
  input S_CARTRIDGE_RAW_ppu_rd_n;
  input S_CARTRIDGE_RAW_ppu_wr_n;
  input S_CARTRIDGE_RAW_romsel_n;
  input S_CARTRIDGE_RAW_system_clk;
  output cpu_d_dir;
  output [7:0]led;
  output ppu_d_dir;

  wire [14:0]DDR_0_addr;
  wire [2:0]DDR_0_ba;
  wire DDR_0_cas_n;
  wire DDR_0_ck_n;
  wire DDR_0_ck_p;
  wire DDR_0_cke;
  wire DDR_0_cs_n;
  wire [3:0]DDR_0_dm;
  wire [31:0]DDR_0_dq;
  wire [3:0]DDR_0_dqs_n;
  wire [3:0]DDR_0_dqs_p;
  wire DDR_0_odt;
  wire DDR_0_ras_n;
  wire DDR_0_reset_n;
  wire DDR_0_we_n;
  wire FIXED_IO_0_ddr_vrn;
  wire FIXED_IO_0_ddr_vrp;
  wire [53:0]FIXED_IO_0_mio;
  wire FIXED_IO_0_ps_clk;
  wire FIXED_IO_0_ps_porb;
  wire FIXED_IO_0_ps_srstb;
  wire S_CARTRIDGE_RAW_ciram_a10;
  wire S_CARTRIDGE_RAW_ciram_ce_n;
  wire [14:0]S_CARTRIDGE_RAW_cpu_addr;
  wire [7:0]S_CARTRIDGE_RAW_cpu_data;
  wire S_CARTRIDGE_RAW_cpu_rw;
  wire S_CARTRIDGE_RAW_irq_n;
  wire S_CARTRIDGE_RAW_m2;
  wire [13:0]S_CARTRIDGE_RAW_ppu_addr;
  wire [7:0]S_CARTRIDGE_RAW_ppu_data;
  wire S_CARTRIDGE_RAW_ppu_rd_n;
  wire S_CARTRIDGE_RAW_ppu_wr_n;
  wire S_CARTRIDGE_RAW_romsel_n;
  wire S_CARTRIDGE_RAW_system_clk;
  wire cpu_d_dir;
  wire [7:0]led;
  wire ppu_d_dir;

  system_top system_top_i
       (.DDR_0_addr(DDR_0_addr),
        .DDR_0_ba(DDR_0_ba),
        .DDR_0_cas_n(DDR_0_cas_n),
        .DDR_0_ck_n(DDR_0_ck_n),
        .DDR_0_ck_p(DDR_0_ck_p),
        .DDR_0_cke(DDR_0_cke),
        .DDR_0_cs_n(DDR_0_cs_n),
        .DDR_0_dm(DDR_0_dm),
        .DDR_0_dq(DDR_0_dq),
        .DDR_0_dqs_n(DDR_0_dqs_n),
        .DDR_0_dqs_p(DDR_0_dqs_p),
        .DDR_0_odt(DDR_0_odt),
        .DDR_0_ras_n(DDR_0_ras_n),
        .DDR_0_reset_n(DDR_0_reset_n),
        .DDR_0_we_n(DDR_0_we_n),
        .FIXED_IO_0_ddr_vrn(FIXED_IO_0_ddr_vrn),
        .FIXED_IO_0_ddr_vrp(FIXED_IO_0_ddr_vrp),
        .FIXED_IO_0_mio(FIXED_IO_0_mio),
        .FIXED_IO_0_ps_clk(FIXED_IO_0_ps_clk),
        .FIXED_IO_0_ps_porb(FIXED_IO_0_ps_porb),
        .FIXED_IO_0_ps_srstb(FIXED_IO_0_ps_srstb),
        .S_CARTRIDGE_RAW_ciram_a10(S_CARTRIDGE_RAW_ciram_a10),
        .S_CARTRIDGE_RAW_ciram_ce_n(S_CARTRIDGE_RAW_ciram_ce_n),
        .S_CARTRIDGE_RAW_cpu_addr(S_CARTRIDGE_RAW_cpu_addr),
        .S_CARTRIDGE_RAW_cpu_data(S_CARTRIDGE_RAW_cpu_data),
        .S_CARTRIDGE_RAW_cpu_rw(S_CARTRIDGE_RAW_cpu_rw),
        .S_CARTRIDGE_RAW_irq_n(S_CARTRIDGE_RAW_irq_n),
        .S_CARTRIDGE_RAW_m2(S_CARTRIDGE_RAW_m2),
        .S_CARTRIDGE_RAW_ppu_addr(S_CARTRIDGE_RAW_ppu_addr),
        .S_CARTRIDGE_RAW_ppu_data(S_CARTRIDGE_RAW_ppu_data),
        .S_CARTRIDGE_RAW_ppu_rd_n(S_CARTRIDGE_RAW_ppu_rd_n),
        .S_CARTRIDGE_RAW_ppu_wr_n(S_CARTRIDGE_RAW_ppu_wr_n),
        .S_CARTRIDGE_RAW_romsel_n(S_CARTRIDGE_RAW_romsel_n),
        .S_CARTRIDGE_RAW_system_clk(S_CARTRIDGE_RAW_system_clk),
        .cpu_d_dir(cpu_d_dir),
        .led(led),
        .ppu_d_dir(ppu_d_dir));
endmodule
