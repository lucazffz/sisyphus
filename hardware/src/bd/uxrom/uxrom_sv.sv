// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// -------------------------------------------------------------------------------
// This file contains confidential and proprietary information
// of AMD and is protected under U.S. and international copyright
// and other intellectual property laws.
//
// DISCLAIMER
// This disclaimer is not a license and does not grant any
// rights to the materials distributed herewith. Except as
// otherwise provided in a valid license issued to you by
// AMD, and to the maximum extent permitted by applicable
// law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
// WITH ALL FAULTS, AND AMD HEREBY DISCLAIMS ALL WARRANTIES
// AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
// BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
// INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
// (2) AMD shall not be liable (whether in contract or tort,
// including negligence, or under any other theory of
// liability) for any loss or damage of any kind or nature
// related to, arising under or in connection with these
// materials, including for any direct, or any indirect,
// special, incidental, or consequential loss or damage
// (including loss of data, profits, goodwill, or any type of
// loss or damage suffered as a result of any action brought
// by a third party) even if such damage or loss was
// reasonably foreseeable or AMD had been advised of the
// possibility of the same.
//
// CRITICAL APPLICATIONS
// AMD products are not designed or intended to be fail-
// safe, or for use in any application requiring fail-safe
// performance, such as life-support or safety devices or
// systems, Class III medical devices, nuclear facilities,
// applications related to the deployment of airbags, or any
// other applications that could lead to death, personal
// injury, or severe property or environmental damage
// (individually and collectively, "Critical
// Applications"). Customer assumes the sole risk and
// liability of any use of AMD products in Critical
// Applications, subject only to applicable laws and
// regulations governing limitations on product liability.
//
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
// PART OF THIS FILE AT ALL TIMES.
//
// DO NOT MODIFY THIS FILE.

// MODULE VLNV: amd.com:blockdesign:uxrom:1.0

`timescale 1ps / 1ps

`include "vivado_interfaces.svh"

module uxrom_sv (
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_CTRL" *)
  (* X_INTERFACE_MODE = "slave S_AXI_CTRL" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXI_CTRL, DATA_WIDTH 32, PROTOCOL AXI4, FREQ_HZ 1e+08, ID_WIDTH 0, ADDR_WIDTH 32, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 1, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN uxrom_s_axi_aclk, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *)
  vivado_aximm_v1_0.slave S_AXI_CTRL,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire BRAM_CHR_MEM_en,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [31:0] BRAM_CHR_MEM_dout,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [31:0] BRAM_CHR_MEM_din,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [3:0] BRAM_CHR_MEM_we,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [12:0] BRAM_CHR_MEM_addr,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire BRAM_CHR_MEM_clk,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire BRAM_CHR_MEM_rst,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire BRAM_PRG_MEM_en,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [31:0] BRAM_PRG_MEM_dout,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [31:0] BRAM_PRG_MEM_din,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [3:0] BRAM_PRG_MEM_we,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [12:0] BRAM_PRG_MEM_addr,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire BRAM_PRG_MEM_clk,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire BRAM_PRG_MEM_rst,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire s_axi_aclk,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire cpu_d_dir,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire ppu_d_dir,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire mapper_rst,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire mapper_en,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [7:0] mapper_number,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire cartridge_m2,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire cartridge_ciram_a10,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire cartridge_ppu_rd_n,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire cartridge_irq_n,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire cartridge_cpu_rw,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [14:0] cartridge_cpu_addr,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [13:0] cartridge_ppu_addr,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire cartridge_ciram_ce_n,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire cartridge_romsel_n,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [7:0] cartridge_cpu_data_in,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [7:0] cartridge_ppu_data_out,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [7:0] cartridge_cpu_data_out
);

  // interface wire assignments
  assign S_AXI_CTRL.ARREADY = 0;
  assign S_AXI_CTRL.AWREADY = 0;
  assign S_AXI_CTRL.BID = 0;
  assign S_AXI_CTRL.BRESP = 0;
  assign S_AXI_CTRL.BUSER = 0;
  assign S_AXI_CTRL.BVALID = 0;
  assign S_AXI_CTRL.RDATA = 0;
  assign S_AXI_CTRL.RID = 0;
  assign S_AXI_CTRL.RLAST = 0;
  assign S_AXI_CTRL.RRESP = 0;
  assign S_AXI_CTRL.RUSER = 0;
  assign S_AXI_CTRL.RVALID = 0;
  assign S_AXI_CTRL.WREADY = 0;

  uxrom inst (
    .BRAM_CHR_MEM_en(BRAM_CHR_MEM_en),
    .BRAM_CHR_MEM_dout(BRAM_CHR_MEM_dout),
    .BRAM_CHR_MEM_din(BRAM_CHR_MEM_din),
    .BRAM_CHR_MEM_we(BRAM_CHR_MEM_we),
    .BRAM_CHR_MEM_addr(BRAM_CHR_MEM_addr),
    .BRAM_CHR_MEM_clk(BRAM_CHR_MEM_clk),
    .BRAM_CHR_MEM_rst(BRAM_CHR_MEM_rst),
    .BRAM_PRG_MEM_en(BRAM_PRG_MEM_en),
    .BRAM_PRG_MEM_dout(BRAM_PRG_MEM_dout),
    .BRAM_PRG_MEM_din(BRAM_PRG_MEM_din),
    .BRAM_PRG_MEM_we(BRAM_PRG_MEM_we),
    .BRAM_PRG_MEM_addr(BRAM_PRG_MEM_addr),
    .BRAM_PRG_MEM_clk(BRAM_PRG_MEM_clk),
    .BRAM_PRG_MEM_rst(BRAM_PRG_MEM_rst),
    .s_axi_aclk(s_axi_aclk),
    .cpu_d_dir(cpu_d_dir),
    .ppu_d_dir(ppu_d_dir),
    .mapper_rst(mapper_rst),
    .mapper_en(mapper_en),
    .mapper_number(mapper_number),
    .cartridge_m2(cartridge_m2),
    .cartridge_ciram_a10(cartridge_ciram_a10),
    .cartridge_ppu_rd_n(cartridge_ppu_rd_n),
    .cartridge_irq_n(cartridge_irq_n),
    .cartridge_cpu_rw(cartridge_cpu_rw),
    .cartridge_cpu_addr(cartridge_cpu_addr),
    .cartridge_ppu_addr(cartridge_ppu_addr),
    .cartridge_ciram_ce_n(cartridge_ciram_ce_n),
    .cartridge_romsel_n(cartridge_romsel_n),
    .cartridge_cpu_data_in(cartridge_cpu_data_in),
    .cartridge_ppu_data_out(cartridge_ppu_data_out),
    .cartridge_cpu_data_out(cartridge_cpu_data_out)
  );

endmodule
