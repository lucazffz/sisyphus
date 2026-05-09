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

// MODULE VLNV: amd.com:blockdesign:nrom:1.0

`timescale 1ps / 1ps

`include "vivado_interfaces.svh"

module nrom_sv (
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_CTRL" *)
  (* X_INTERFACE_MODE = "slave S_AXI_CTRL" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXI_CTRL, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 32, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 1, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN nrom_axi_aclk, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *)
  vivado_axi4_lite_v1_0.slave S_AXI_CTRL,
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
  output wire [14:0] BRAM_PRG_MEM_addr,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire BRAM_PRG_MEM_rst,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire S_CARTRIDGE_ciram_a10,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire S_CARTRIDGE_ppu_rd_n,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire S_CARTRIDGE_irq_n,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire S_CARTRIDGE_cpu_rw,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [14:0] S_CARTRIDGE_cpu_addr,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [13:0] S_CARTRIDGE_ppu_addr,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire S_CARTRIDGE_ciram_ce_n,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire S_CARTRIDGE_romsel_n,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [7:0] S_CARTRIDGE_ppu_data_out,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [7:0] S_CARTRIDGE_cpu_data_out,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire cpu_d_tx_en,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire ppu_d_tx_en,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire s_axi_aresetn,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire en,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [7:0] id,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire s_axi_aclk
);

  nrom inst (
    .S_AXI_CTRL_awaddr(S_AXI_CTRL.AWADDR),
    .S_AXI_CTRL_awprot(S_AXI_CTRL.AWPROT),
    .S_AXI_CTRL_awvalid(S_AXI_CTRL.AWVALID),
    .S_AXI_CTRL_awready(S_AXI_CTRL.AWREADY),
    .S_AXI_CTRL_wdata(S_AXI_CTRL.WDATA),
    .S_AXI_CTRL_wstrb(S_AXI_CTRL.WSTRB),
    .S_AXI_CTRL_wvalid(S_AXI_CTRL.WVALID),
    .S_AXI_CTRL_wready(S_AXI_CTRL.WREADY),
    .S_AXI_CTRL_bresp(S_AXI_CTRL.BRESP),
    .S_AXI_CTRL_bvalid(S_AXI_CTRL.BVALID),
    .S_AXI_CTRL_bready(S_AXI_CTRL.BREADY),
    .S_AXI_CTRL_araddr(S_AXI_CTRL.ARADDR),
    .S_AXI_CTRL_arprot(S_AXI_CTRL.ARPROT),
    .S_AXI_CTRL_arvalid(S_AXI_CTRL.ARVALID),
    .S_AXI_CTRL_arready(S_AXI_CTRL.ARREADY),
    .S_AXI_CTRL_rdata(S_AXI_CTRL.RDATA),
    .S_AXI_CTRL_rresp(S_AXI_CTRL.RRESP),
    .S_AXI_CTRL_rvalid(S_AXI_CTRL.RVALID),
    .S_AXI_CTRL_rready(S_AXI_CTRL.RREADY),
    .BRAM_CHR_MEM_en(BRAM_CHR_MEM_en),
    .BRAM_CHR_MEM_dout(BRAM_CHR_MEM_dout),
    .BRAM_CHR_MEM_din(BRAM_CHR_MEM_din),
    .BRAM_CHR_MEM_we(BRAM_CHR_MEM_we),
    .BRAM_CHR_MEM_addr(BRAM_CHR_MEM_addr),
    .BRAM_CHR_MEM_rst(BRAM_CHR_MEM_rst),
    .BRAM_PRG_MEM_en(BRAM_PRG_MEM_en),
    .BRAM_PRG_MEM_dout(BRAM_PRG_MEM_dout),
    .BRAM_PRG_MEM_din(BRAM_PRG_MEM_din),
    .BRAM_PRG_MEM_we(BRAM_PRG_MEM_we),
    .BRAM_PRG_MEM_addr(BRAM_PRG_MEM_addr),
    .BRAM_PRG_MEM_rst(BRAM_PRG_MEM_rst),
    .S_CARTRIDGE_ciram_a10(S_CARTRIDGE_ciram_a10),
    .S_CARTRIDGE_ppu_rd_n(S_CARTRIDGE_ppu_rd_n),
    .S_CARTRIDGE_irq_n(S_CARTRIDGE_irq_n),
    .S_CARTRIDGE_cpu_rw(S_CARTRIDGE_cpu_rw),
    .S_CARTRIDGE_cpu_addr(S_CARTRIDGE_cpu_addr),
    .S_CARTRIDGE_ppu_addr(S_CARTRIDGE_ppu_addr),
    .S_CARTRIDGE_ciram_ce_n(S_CARTRIDGE_ciram_ce_n),
    .S_CARTRIDGE_romsel_n(S_CARTRIDGE_romsel_n),
    .S_CARTRIDGE_ppu_data_out(S_CARTRIDGE_ppu_data_out),
    .S_CARTRIDGE_cpu_data_out(S_CARTRIDGE_cpu_data_out),
    .cpu_d_tx_en(cpu_d_tx_en),
    .ppu_d_tx_en(ppu_d_tx_en),
    .s_axi_aresetn(s_axi_aresetn),
    .en(en),
    .id(id),
    .s_axi_aclk(s_axi_aclk)
  );

endmodule
