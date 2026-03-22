// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Sun Mar 22 17:25:42 2026
// Host        : lucazs-desktop running 64-bit unknown
// Command     : write_verilog -force -mode synth_stub
//               /home/lucaz/Projects/sisyphus/hardware/src/bd/design_1/ip/design_1_nrom_0_0/design_1_nrom_0_0_stub.v
// Design      : design_1_nrom_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg484-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "design_1_nrom_0_0,nrom,{}" *) (* CORE_GENERATION_INFO = "design_1_nrom_0_0,nrom,{x_ipProduct=Vivado 2025.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=nrom,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) 
(* IP_DEFINITION_SOURCE = "module_ref" *) (* X_CORE_INFO = "nrom,Vivado 2025.2" *) 
module design_1_nrom_0_0(s_mapper_ciram_a10, s_mapper_ppu_rd_n, 
  s_mapper_irq_n, s_mapper_cpu_addr, s_mapper_ppu_addr, s_mapper_ppu_a13_n, 
  s_mapper_ciram_ce_n, s_mapper_romsel_n, s_mapper_cpu_d_tx_en, s_mapper_ppu_d_tx_en, 
  prg_addr, prg_we, prg_en, chr_addr, chr_we, chr_en)
/* synthesis syn_black_box black_box_pad_pin="s_mapper_ciram_a10,s_mapper_ppu_rd_n,s_mapper_irq_n,s_mapper_cpu_addr[13:0],s_mapper_ppu_addr[12:0],s_mapper_ppu_a13_n,s_mapper_ciram_ce_n,s_mapper_romsel_n,s_mapper_cpu_d_tx_en,s_mapper_ppu_d_tx_en,prg_addr[13:0],prg_we,prg_en,chr_addr[12:0],chr_we,chr_en" */;
  (* X_INTERFACE_INFO = "user:user:mapper:1.1 s_mapper CIRAM_A10" *) (* X_INTERFACE_MODE = "slave" *) output s_mapper_ciram_a10;
  (* X_INTERFACE_INFO = "user:user:mapper:1.1 s_mapper PPU_RD_N" *) input s_mapper_ppu_rd_n;
  (* X_INTERFACE_INFO = "user:user:mapper:1.1 s_mapper IRQ_N" *) output s_mapper_irq_n;
  (* X_INTERFACE_INFO = "user:user:mapper:1.1 s_mapper CPU_ADDR" *) input [13:0]s_mapper_cpu_addr;
  (* X_INTERFACE_INFO = "user:user:mapper:1.1 s_mapper PPU_ADDR" *) input [12:0]s_mapper_ppu_addr;
  (* X_INTERFACE_INFO = "user:user:mapper:1.1 s_mapper PPU_A13_N" *) input s_mapper_ppu_a13_n;
  (* X_INTERFACE_INFO = "user:user:mapper:1.1 s_mapper CIRAM_CE_N" *) output s_mapper_ciram_ce_n;
  (* X_INTERFACE_INFO = "user:user:mapper:1.1 s_mapper ROMSEL_N" *) input s_mapper_romsel_n;
  (* X_INTERFACE_INFO = "user:user:mapper:1.1 s_mapper CPU_D_TX_EN" *) output s_mapper_cpu_d_tx_en;
  (* X_INTERFACE_INFO = "user:user:mapper:1.1 s_mapper PPU_D_TX_EN" *) output s_mapper_ppu_d_tx_en;
  output [13:0]prg_addr;
  output prg_we;
  output prg_en;
  output [12:0]chr_addr;
  output chr_we;
  output chr_en;
endmodule
