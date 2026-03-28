// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Sat Mar 28 21:26:08 2026
// Host        : lucazs-desktop running 64-bit unknown
// Command     : write_verilog -force -mode synth_stub
//               /home/lucaz/Projects/sisyphus/hardware/src/bd/design_1/ip/design_1_mapper_wrapper_0_1/design_1_mapper_wrapper_0_1_stub.v
// Design      : design_1_mapper_wrapper_0_1
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg484-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "design_1_mapper_wrapper_0_1,mapper_wrapper,{}" *) (* CORE_GENERATION_INFO = "design_1_mapper_wrapper_0_1,mapper_wrapper,{x_ipProduct=Vivado 2025.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=mapper_wrapper,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED,MEM_DEPTH=8192}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) 
(* IP_DEFINITION_SOURCE = "module_ref" *) (* X_CORE_INFO = "mapper_wrapper,Vivado 2025.2" *) 
module design_1_mapper_wrapper_0_1(cartridge_ppu_d, cartridge_ppu_a, 
  cartridge_ppu_a13_n, cartridge_ppu_wr_n, cartridge_ppu_rd_n, cartridge_cpu_d, 
  cartridge_cpu_a, cartridge_cpu_rw, cartridge_m2, cartridge_system_clk, 
  cartridge_romsel_n, cartridge_irq_n, cartridge_ciram_ce_n, cartridge_ciram_a10, 
  bram_prg_addr, bram_prg_din, bram_prg_dout, bram_prg_clk, bram_prg_en, bram_prg_rst, 
  bram_prg_we, bram_chr_addr, bram_chr_din, bram_chr_dout, bram_chr_clk, bram_chr_en, 
  bram_chr_rst, bram_chr_we, temp_cpu_data, temp_ppu_data, clk, cpu_data_dir, ppu_data_dir)
/* synthesis syn_black_box black_box_pad_pin="cartridge_ppu_d[7:0],cartridge_ppu_a[13:0],cartridge_ppu_a13_n,cartridge_ppu_wr_n,cartridge_ppu_rd_n,cartridge_cpu_d[7:0],cartridge_cpu_a[14:0],cartridge_cpu_rw,cartridge_m2,cartridge_system_clk,cartridge_romsel_n,cartridge_irq_n,cartridge_ciram_ce_n,cartridge_ciram_a10,bram_prg_addr[12:0],bram_prg_din[31:0],bram_prg_dout[31:0],bram_prg_clk,bram_prg_en,bram_prg_rst,bram_prg_we[3:0],bram_chr_addr[12:0],bram_chr_din[31:0],bram_chr_dout[31:0],bram_chr_clk,bram_chr_en,bram_chr_rst,bram_chr_we[3:0],temp_cpu_data[7:0],temp_ppu_data[7:0],clk,cpu_data_dir,ppu_data_dir" */;
  (* X_INTERFACE_INFO = "user:user:cartridge:1.1 CARTRIDGE PPU_DATA" *) (* X_INTERFACE_MODE = "slave" *) inout [7:0]cartridge_ppu_d;
  (* X_INTERFACE_INFO = "user:user:cartridge:1.1 CARTRIDGE PPU_ADDR" *) input [13:0]cartridge_ppu_a;
  (* X_INTERFACE_INFO = "user:user:cartridge:1.1 CARTRIDGE PPU_A13_N" *) input cartridge_ppu_a13_n;
  (* X_INTERFACE_INFO = "user:user:cartridge:1.1 CARTRIDGE PPU_WR_N" *) input cartridge_ppu_wr_n;
  (* X_INTERFACE_INFO = "user:user:cartridge:1.1 CARTRIDGE PPU_RD_N" *) input cartridge_ppu_rd_n;
  (* X_INTERFACE_INFO = "user:user:cartridge:1.1 CARTRIDGE CPU_DATA" *) inout [7:0]cartridge_cpu_d;
  (* X_INTERFACE_INFO = "user:user:cartridge:1.1 CARTRIDGE CPU_ADDR" *) input [14:0]cartridge_cpu_a;
  (* X_INTERFACE_INFO = "user:user:cartridge:1.1 CARTRIDGE CPU_RW" *) input cartridge_cpu_rw;
  (* X_INTERFACE_INFO = "user:user:cartridge:1.1 CARTRIDGE M2" *) input cartridge_m2;
  (* X_INTERFACE_INFO = "user:user:cartridge:1.1 CARTRIDGE SYSTEM_CLK" *) input cartridge_system_clk;
  (* X_INTERFACE_INFO = "user:user:cartridge:1.1 CARTRIDGE ROMSEL_N" *) input cartridge_romsel_n;
  (* X_INTERFACE_INFO = "user:user:cartridge:1.1 CARTRIDGE IRQ_N" *) output cartridge_irq_n;
  (* X_INTERFACE_INFO = "user:user:cartridge:1.1 CARTRIDGE CIRAM_CE_N" *) output cartridge_ciram_ce_n;
  (* X_INTERFACE_INFO = "user:user:cartridge:1.1 CARTRIDGE CIRAM_A10" *) output cartridge_ciram_a10;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PRG ADDR" *) (* X_INTERFACE_MODE = "master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME BRAM_PRG, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) output [12:0]bram_prg_addr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PRG DIN" *) output [31:0]bram_prg_din;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PRG DOUT" *) input [31:0]bram_prg_dout;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PRG CLK" *) output bram_prg_clk;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PRG EN" *) output bram_prg_en;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PRG RST" *) output bram_prg_rst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PRG WE" *) output [3:0]bram_prg_we;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_CHR ADDR" *) (* X_INTERFACE_MODE = "master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME BRAM_CHR, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) output [12:0]bram_chr_addr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_CHR DIN" *) output [31:0]bram_chr_din;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_CHR DOUT" *) input [31:0]bram_chr_dout;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_CHR CLK" *) output bram_chr_clk;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_CHR EN" *) output bram_chr_en;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_CHR RST" *) output bram_chr_rst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_CHR WE" *) output [3:0]bram_chr_we;
  output [7:0]temp_cpu_data;
  output [7:0]temp_ppu_data;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, FREQ_HZ 1e+08, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input clk;
  output cpu_data_dir;
  output ppu_data_dir;
endmodule
