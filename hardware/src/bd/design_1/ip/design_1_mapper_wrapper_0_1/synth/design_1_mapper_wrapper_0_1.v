// (c) Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// (c) Copyright 2022-2026 Advanced Micro Devices, Inc. All rights reserved.
// 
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


// IP VLNV: xilinx.com:module_ref:mapper_wrapper:1.0
// IP Revision: 1

(* X_CORE_INFO = "mapper_wrapper,Vivado 2025.2" *)
(* CHECK_LICENSE_TYPE = "design_1_mapper_wrapper_0_1,mapper_wrapper,{}" *)
(* CORE_GENERATION_INFO = "design_1_mapper_wrapper_0_1,mapper_wrapper,{x_ipProduct=Vivado 2025.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=mapper_wrapper,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED,MEM_DEPTH=8192}" *)
(* IP_DEFINITION_SOURCE = "module_ref" *)
(* DowngradeIPIdentifiedWarnings = "yes" *)
module design_1_mapper_wrapper_0_1 (
  cartridge_ppu_d,
  cartridge_ppu_a,
  cartridge_ppu_a13_n,
  cartridge_ppu_wr_n,
  cartridge_ppu_rd_n,
  cartridge_cpu_d,
  cartridge_cpu_a,
  cartridge_cpu_rw,
  cartridge_m2,
  cartridge_system_clk,
  cartridge_romsel_n,
  cartridge_irq_n,
  cartridge_ciram_ce_n,
  cartridge_ciram_a10,
  bram_prg_addr,
  bram_prg_din,
  bram_prg_dout,
  bram_prg_clk,
  bram_prg_en,
  bram_prg_rst,
  bram_prg_we,
  bram_chr_addr,
  bram_chr_din,
  bram_chr_dout,
  bram_chr_clk,
  bram_chr_en,
  bram_chr_rst,
  bram_chr_we,
  temp_cpu_data,
  temp_ppu_data,
  clk,
  cpu_data_dir,
  ppu_data_dir
);

(* X_INTERFACE_INFO = "user:user:cartridge:1.1 CARTRIDGE PPU_DATA" *)
(* X_INTERFACE_MODE = "slave" *)
inout wire [7 : 0] cartridge_ppu_d;
(* X_INTERFACE_INFO = "user:user:cartridge:1.1 CARTRIDGE PPU_ADDR" *)
input wire [13 : 0] cartridge_ppu_a;
(* X_INTERFACE_INFO = "user:user:cartridge:1.1 CARTRIDGE PPU_A13_N" *)
input wire cartridge_ppu_a13_n;
(* X_INTERFACE_INFO = "user:user:cartridge:1.1 CARTRIDGE PPU_WR_N" *)
input wire cartridge_ppu_wr_n;
(* X_INTERFACE_INFO = "user:user:cartridge:1.1 CARTRIDGE PPU_RD_N" *)
input wire cartridge_ppu_rd_n;
(* X_INTERFACE_INFO = "user:user:cartridge:1.1 CARTRIDGE CPU_DATA" *)
inout wire [7 : 0] cartridge_cpu_d;
(* X_INTERFACE_INFO = "user:user:cartridge:1.1 CARTRIDGE CPU_ADDR" *)
input wire [14 : 0] cartridge_cpu_a;
(* X_INTERFACE_INFO = "user:user:cartridge:1.1 CARTRIDGE CPU_RW" *)
input wire cartridge_cpu_rw;
(* X_INTERFACE_INFO = "user:user:cartridge:1.1 CARTRIDGE M2" *)
input wire cartridge_m2;
(* X_INTERFACE_INFO = "user:user:cartridge:1.1 CARTRIDGE SYSTEM_CLK" *)
input wire cartridge_system_clk;
(* X_INTERFACE_INFO = "user:user:cartridge:1.1 CARTRIDGE ROMSEL_N" *)
input wire cartridge_romsel_n;
(* X_INTERFACE_INFO = "user:user:cartridge:1.1 CARTRIDGE IRQ_N" *)
output wire cartridge_irq_n;
(* X_INTERFACE_INFO = "user:user:cartridge:1.1 CARTRIDGE CIRAM_CE_N" *)
output wire cartridge_ciram_ce_n;
(* X_INTERFACE_INFO = "user:user:cartridge:1.1 CARTRIDGE CIRAM_A10" *)
output wire cartridge_ciram_a10;
(* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PRG ADDR" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME BRAM_PRG, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *)
output wire [12 : 0] bram_prg_addr;
(* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PRG DIN" *)
output wire [31 : 0] bram_prg_din;
(* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PRG DOUT" *)
input wire [31 : 0] bram_prg_dout;
(* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PRG CLK" *)
output wire bram_prg_clk;
(* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PRG EN" *)
output wire bram_prg_en;
(* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PRG RST" *)
output wire bram_prg_rst;
(* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PRG WE" *)
output wire [3 : 0] bram_prg_we;
(* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_CHR ADDR" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME BRAM_CHR, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *)
output wire [12 : 0] bram_chr_addr;
(* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_CHR DIN" *)
output wire [31 : 0] bram_chr_din;
(* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_CHR DOUT" *)
input wire [31 : 0] bram_chr_dout;
(* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_CHR CLK" *)
output wire bram_chr_clk;
(* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_CHR EN" *)
output wire bram_chr_en;
(* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_CHR RST" *)
output wire bram_chr_rst;
(* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_CHR WE" *)
output wire [3 : 0] bram_chr_we;
output wire [7 : 0] temp_cpu_data;
output wire [7 : 0] temp_ppu_data;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, FREQ_HZ 1e+08, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *)
input wire clk;
output wire cpu_data_dir;
output wire ppu_data_dir;

  mapper_wrapper #(
    .MEM_DEPTH(8192)
  ) inst (
    .cartridge_ppu_d(cartridge_ppu_d),
    .cartridge_ppu_a(cartridge_ppu_a),
    .cartridge_ppu_a13_n(cartridge_ppu_a13_n),
    .cartridge_ppu_wr_n(cartridge_ppu_wr_n),
    .cartridge_ppu_rd_n(cartridge_ppu_rd_n),
    .cartridge_cpu_d(cartridge_cpu_d),
    .cartridge_cpu_a(cartridge_cpu_a),
    .cartridge_cpu_rw(cartridge_cpu_rw),
    .cartridge_m2(cartridge_m2),
    .cartridge_system_clk(cartridge_system_clk),
    .cartridge_romsel_n(cartridge_romsel_n),
    .cartridge_irq_n(cartridge_irq_n),
    .cartridge_ciram_ce_n(cartridge_ciram_ce_n),
    .cartridge_ciram_a10(cartridge_ciram_a10),
    .bram_prg_addr(bram_prg_addr),
    .bram_prg_din(bram_prg_din),
    .bram_prg_dout(bram_prg_dout),
    .bram_prg_clk(bram_prg_clk),
    .bram_prg_en(bram_prg_en),
    .bram_prg_rst(bram_prg_rst),
    .bram_prg_we(bram_prg_we),
    .bram_chr_addr(bram_chr_addr),
    .bram_chr_din(bram_chr_din),
    .bram_chr_dout(bram_chr_dout),
    .bram_chr_clk(bram_chr_clk),
    .bram_chr_en(bram_chr_en),
    .bram_chr_rst(bram_chr_rst),
    .bram_chr_we(bram_chr_we),
    .temp_cpu_data(temp_cpu_data),
    .temp_ppu_data(temp_ppu_data),
    .clk(clk),
    .cpu_data_dir(cpu_data_dir),
    .ppu_data_dir(ppu_data_dir)
  );
endmodule
