// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Sat Mar 28 21:26:09 2026
// Host        : lucazs-desktop running 64-bit unknown
// Command     : write_verilog -force -mode funcsim
//               /home/lucaz/Projects/sisyphus/hardware/src/bd/design_1/ip/design_1_mapper_wrapper_0_1/design_1_mapper_wrapper_0_1_sim_netlist.v
// Design      : design_1_mapper_wrapper_0_1
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg484-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_mapper_wrapper_0_1,mapper_wrapper,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "mapper_wrapper,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module design_1_mapper_wrapper_0_1
   (cartridge_ppu_d,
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
    ppu_data_dir);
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

  wire \<const0> ;
  wire \<const1> ;
  wire [31:0]bram_chr_din;
  wire [31:0]bram_chr_dout;
  wire [3:0]bram_chr_we;
  wire [31:0]bram_prg_din;
  wire [31:0]bram_prg_dout;
  wire [3:0]bram_prg_we;
  wire [14:0]cartridge_cpu_a;
  wire [7:0]cartridge_cpu_d;
  wire cartridge_cpu_rw;
  wire [13:0]cartridge_ppu_a;
  wire cartridge_ppu_a13_n;
  wire [7:0]cartridge_ppu_d;
  wire cartridge_ppu_rd_n;
  wire cartridge_ppu_wr_n;
  wire cartridge_romsel_n;
  wire clk;
  wire cpu_data_dir;
  wire ppu_data_dir;
  wire [7:0]temp_cpu_data;
  wire [7:0]temp_ppu_data;

  assign bram_chr_addr[12:0] = cartridge_ppu_a[12:0];
  assign bram_chr_clk = clk;
  assign bram_chr_en = \<const1> ;
  assign bram_chr_rst = \<const0> ;
  assign bram_prg_addr[12:0] = cartridge_cpu_a[12:0];
  assign bram_prg_clk = clk;
  assign bram_prg_en = \<const1> ;
  assign bram_prg_rst = \<const0> ;
  assign cartridge_ciram_a10 = cartridge_ppu_a13_n;
  assign cartridge_ciram_ce_n = \<const1> ;
  assign cartridge_irq_n = \<const1> ;
  GND GND
       (.G(\<const0> ));
  VCC VCC
       (.P(\<const1> ));
  LUT3 #(
    .INIT(8'h01)) 
    \bram_chr_we[0]_INST_0 
       (.I0(cartridge_ppu_a[0]),
        .I1(cartridge_ppu_a[1]),
        .I2(cartridge_ppu_wr_n),
        .O(bram_chr_we[0]));
  LUT3 #(
    .INIT(8'h04)) 
    \bram_chr_we[1]_INST_0 
       (.I0(cartridge_ppu_a[1]),
        .I1(cartridge_ppu_a[0]),
        .I2(cartridge_ppu_wr_n),
        .O(bram_chr_we[1]));
  LUT3 #(
    .INIT(8'h04)) 
    \bram_chr_we[2]_INST_0 
       (.I0(cartridge_ppu_a[0]),
        .I1(cartridge_ppu_a[1]),
        .I2(cartridge_ppu_wr_n),
        .O(bram_chr_we[2]));
  LUT3 #(
    .INIT(8'h08)) 
    \bram_chr_we[3]_INST_0 
       (.I0(cartridge_ppu_a[0]),
        .I1(cartridge_ppu_a[1]),
        .I2(cartridge_ppu_wr_n),
        .O(bram_chr_we[3]));
  LUT3 #(
    .INIT(8'h01)) 
    \bram_prg_we[0]_INST_0 
       (.I0(cartridge_cpu_a[0]),
        .I1(cartridge_cpu_a[1]),
        .I2(cartridge_cpu_rw),
        .O(bram_prg_we[0]));
  LUT3 #(
    .INIT(8'h04)) 
    \bram_prg_we[1]_INST_0 
       (.I0(cartridge_cpu_a[1]),
        .I1(cartridge_cpu_a[0]),
        .I2(cartridge_cpu_rw),
        .O(bram_prg_we[1]));
  LUT3 #(
    .INIT(8'h04)) 
    \bram_prg_we[2]_INST_0 
       (.I0(cartridge_cpu_a[0]),
        .I1(cartridge_cpu_a[1]),
        .I2(cartridge_cpu_rw),
        .O(bram_prg_we[2]));
  LUT3 #(
    .INIT(8'h08)) 
    \bram_prg_we[3]_INST_0 
       (.I0(cartridge_cpu_a[0]),
        .I1(cartridge_cpu_a[1]),
        .I2(cartridge_cpu_rw),
        .O(bram_prg_we[3]));
  LUT2 #(
    .INIT(4'hB)) 
    cpu_data_dir_INST_0
       (.I0(cartridge_romsel_n),
        .I1(cartridge_cpu_rw),
        .O(cpu_data_dir));
  design_1_mapper_wrapper_0_1_mapper_wrapper inst
       (.bram_chr_din(bram_chr_din),
        .bram_chr_dout(bram_chr_dout),
        .bram_prg_din(bram_prg_din),
        .bram_prg_dout(bram_prg_dout),
        .cartridge_cpu_a(cartridge_cpu_a[1:0]),
        .cartridge_cpu_d(cartridge_cpu_d),
        .cartridge_cpu_rw(cartridge_cpu_rw),
        .cartridge_ppu_a(cartridge_ppu_a[1:0]),
        .cartridge_ppu_a13_n(cartridge_ppu_a13_n),
        .cartridge_ppu_d(cartridge_ppu_d),
        .cartridge_ppu_rd_n(cartridge_ppu_rd_n),
        .cartridge_romsel_n(cartridge_romsel_n),
        .temp_cpu_data(temp_cpu_data),
        .temp_ppu_data(temp_ppu_data));
  LUT2 #(
    .INIT(4'hB)) 
    ppu_data_dir_INST_0
       (.I0(cartridge_ppu_rd_n),
        .I1(cartridge_ppu_a13_n),
        .O(ppu_data_dir));
endmodule

(* ORIG_REF_NAME = "mapper_wrapper" *) 
module design_1_mapper_wrapper_0_1_mapper_wrapper
   (temp_cpu_data,
    temp_ppu_data,
    bram_prg_din,
    bram_chr_din,
    cartridge_cpu_d,
    cartridge_ppu_d,
    cartridge_cpu_rw,
    cartridge_romsel_n,
    cartridge_ppu_a13_n,
    cartridge_ppu_rd_n,
    cartridge_cpu_a,
    bram_prg_dout,
    cartridge_ppu_a,
    bram_chr_dout);
  output [7:0]temp_cpu_data;
  output [7:0]temp_ppu_data;
  output [31:0]bram_prg_din;
  output [31:0]bram_chr_din;
  inout [7:0]cartridge_cpu_d;
  inout [7:0]cartridge_ppu_d;
  input cartridge_cpu_rw;
  input cartridge_romsel_n;
  input cartridge_ppu_a13_n;
  input cartridge_ppu_rd_n;
  input [1:0]cartridge_cpu_a;
  input [31:0]bram_prg_dout;
  input [1:0]cartridge_ppu_a;
  input [31:0]bram_chr_dout;

  wire [31:0]bram_chr_din;
  wire [31:0]bram_chr_dout;
  wire [31:0]bram_prg_din;
  wire [31:0]bram_prg_dout;
  wire [1:0]cartridge_cpu_a;
  wire [7:0]cartridge_cpu_d;
  wire cartridge_cpu_rw;
  wire [1:0]cartridge_ppu_a;
  wire cartridge_ppu_a13_n;
  wire [7:0]cartridge_ppu_d;
  wire cartridge_ppu_rd_n;
  wire cartridge_romsel_n;
  wire [7:0]chr_target_byte;
  wire [7:0]prg_target_byte;
  wire [7:0]temp_cpu_data;
  wire [7:0]temp_ppu_data;

  LUT5 #(
    .INIT(32'h04000404)) 
    \bram_chr_din[0]_INST_0 
       (.I0(cartridge_ppu_a[1]),
        .I1(cartridge_ppu_d[0]),
        .I2(cartridge_ppu_a[0]),
        .I3(cartridge_ppu_rd_n),
        .I4(cartridge_ppu_a13_n),
        .O(bram_chr_din[0]));
  LUT5 #(
    .INIT(32'h40004040)) 
    \bram_chr_din[10]_INST_0 
       (.I0(cartridge_ppu_a[1]),
        .I1(cartridge_ppu_a[0]),
        .I2(cartridge_ppu_d[2]),
        .I3(cartridge_ppu_rd_n),
        .I4(cartridge_ppu_a13_n),
        .O(bram_chr_din[10]));
  LUT5 #(
    .INIT(32'h40004040)) 
    \bram_chr_din[11]_INST_0 
       (.I0(cartridge_ppu_a[1]),
        .I1(cartridge_ppu_a[0]),
        .I2(cartridge_ppu_d[3]),
        .I3(cartridge_ppu_rd_n),
        .I4(cartridge_ppu_a13_n),
        .O(bram_chr_din[11]));
  LUT5 #(
    .INIT(32'h40004040)) 
    \bram_chr_din[12]_INST_0 
       (.I0(cartridge_ppu_a[1]),
        .I1(cartridge_ppu_a[0]),
        .I2(cartridge_ppu_d[4]),
        .I3(cartridge_ppu_rd_n),
        .I4(cartridge_ppu_a13_n),
        .O(bram_chr_din[12]));
  LUT5 #(
    .INIT(32'h40004040)) 
    \bram_chr_din[13]_INST_0 
       (.I0(cartridge_ppu_a[1]),
        .I1(cartridge_ppu_a[0]),
        .I2(cartridge_ppu_d[5]),
        .I3(cartridge_ppu_rd_n),
        .I4(cartridge_ppu_a13_n),
        .O(bram_chr_din[13]));
  LUT5 #(
    .INIT(32'h40004040)) 
    \bram_chr_din[14]_INST_0 
       (.I0(cartridge_ppu_a[1]),
        .I1(cartridge_ppu_a[0]),
        .I2(cartridge_ppu_d[6]),
        .I3(cartridge_ppu_rd_n),
        .I4(cartridge_ppu_a13_n),
        .O(bram_chr_din[14]));
  LUT5 #(
    .INIT(32'h40004040)) 
    \bram_chr_din[15]_INST_0 
       (.I0(cartridge_ppu_a[1]),
        .I1(cartridge_ppu_a[0]),
        .I2(cartridge_ppu_d[7]),
        .I3(cartridge_ppu_rd_n),
        .I4(cartridge_ppu_a13_n),
        .O(bram_chr_din[15]));
  LUT5 #(
    .INIT(32'h20002020)) 
    \bram_chr_din[16]_INST_0 
       (.I0(cartridge_ppu_d[0]),
        .I1(cartridge_ppu_a[0]),
        .I2(cartridge_ppu_a[1]),
        .I3(cartridge_ppu_rd_n),
        .I4(cartridge_ppu_a13_n),
        .O(bram_chr_din[16]));
  LUT5 #(
    .INIT(32'h20002020)) 
    \bram_chr_din[17]_INST_0 
       (.I0(cartridge_ppu_d[1]),
        .I1(cartridge_ppu_a[0]),
        .I2(cartridge_ppu_a[1]),
        .I3(cartridge_ppu_rd_n),
        .I4(cartridge_ppu_a13_n),
        .O(bram_chr_din[17]));
  LUT5 #(
    .INIT(32'h20002020)) 
    \bram_chr_din[18]_INST_0 
       (.I0(cartridge_ppu_d[2]),
        .I1(cartridge_ppu_a[0]),
        .I2(cartridge_ppu_a[1]),
        .I3(cartridge_ppu_rd_n),
        .I4(cartridge_ppu_a13_n),
        .O(bram_chr_din[18]));
  LUT5 #(
    .INIT(32'h20002020)) 
    \bram_chr_din[19]_INST_0 
       (.I0(cartridge_ppu_d[3]),
        .I1(cartridge_ppu_a[0]),
        .I2(cartridge_ppu_a[1]),
        .I3(cartridge_ppu_rd_n),
        .I4(cartridge_ppu_a13_n),
        .O(bram_chr_din[19]));
  LUT5 #(
    .INIT(32'h04000404)) 
    \bram_chr_din[1]_INST_0 
       (.I0(cartridge_ppu_a[1]),
        .I1(cartridge_ppu_d[1]),
        .I2(cartridge_ppu_a[0]),
        .I3(cartridge_ppu_rd_n),
        .I4(cartridge_ppu_a13_n),
        .O(bram_chr_din[1]));
  LUT5 #(
    .INIT(32'h20002020)) 
    \bram_chr_din[20]_INST_0 
       (.I0(cartridge_ppu_d[4]),
        .I1(cartridge_ppu_a[0]),
        .I2(cartridge_ppu_a[1]),
        .I3(cartridge_ppu_rd_n),
        .I4(cartridge_ppu_a13_n),
        .O(bram_chr_din[20]));
  LUT5 #(
    .INIT(32'h20002020)) 
    \bram_chr_din[21]_INST_0 
       (.I0(cartridge_ppu_d[5]),
        .I1(cartridge_ppu_a[0]),
        .I2(cartridge_ppu_a[1]),
        .I3(cartridge_ppu_rd_n),
        .I4(cartridge_ppu_a13_n),
        .O(bram_chr_din[21]));
  LUT5 #(
    .INIT(32'h20002020)) 
    \bram_chr_din[22]_INST_0 
       (.I0(cartridge_ppu_d[6]),
        .I1(cartridge_ppu_a[0]),
        .I2(cartridge_ppu_a[1]),
        .I3(cartridge_ppu_rd_n),
        .I4(cartridge_ppu_a13_n),
        .O(bram_chr_din[22]));
  LUT5 #(
    .INIT(32'h20002020)) 
    \bram_chr_din[23]_INST_0 
       (.I0(cartridge_ppu_d[7]),
        .I1(cartridge_ppu_a[0]),
        .I2(cartridge_ppu_a[1]),
        .I3(cartridge_ppu_rd_n),
        .I4(cartridge_ppu_a13_n),
        .O(bram_chr_din[23]));
  LUT5 #(
    .INIT(32'h80008080)) 
    \bram_chr_din[24]_INST_0 
       (.I0(cartridge_ppu_a[0]),
        .I1(cartridge_ppu_d[0]),
        .I2(cartridge_ppu_a[1]),
        .I3(cartridge_ppu_rd_n),
        .I4(cartridge_ppu_a13_n),
        .O(bram_chr_din[24]));
  LUT5 #(
    .INIT(32'h80008080)) 
    \bram_chr_din[25]_INST_0 
       (.I0(cartridge_ppu_a[0]),
        .I1(cartridge_ppu_d[1]),
        .I2(cartridge_ppu_a[1]),
        .I3(cartridge_ppu_rd_n),
        .I4(cartridge_ppu_a13_n),
        .O(bram_chr_din[25]));
  LUT5 #(
    .INIT(32'h80008080)) 
    \bram_chr_din[26]_INST_0 
       (.I0(cartridge_ppu_a[0]),
        .I1(cartridge_ppu_d[2]),
        .I2(cartridge_ppu_a[1]),
        .I3(cartridge_ppu_rd_n),
        .I4(cartridge_ppu_a13_n),
        .O(bram_chr_din[26]));
  LUT5 #(
    .INIT(32'h80008080)) 
    \bram_chr_din[27]_INST_0 
       (.I0(cartridge_ppu_a[0]),
        .I1(cartridge_ppu_d[3]),
        .I2(cartridge_ppu_a[1]),
        .I3(cartridge_ppu_rd_n),
        .I4(cartridge_ppu_a13_n),
        .O(bram_chr_din[27]));
  LUT5 #(
    .INIT(32'h80008080)) 
    \bram_chr_din[28]_INST_0 
       (.I0(cartridge_ppu_a[0]),
        .I1(cartridge_ppu_d[4]),
        .I2(cartridge_ppu_a[1]),
        .I3(cartridge_ppu_rd_n),
        .I4(cartridge_ppu_a13_n),
        .O(bram_chr_din[28]));
  LUT5 #(
    .INIT(32'h80008080)) 
    \bram_chr_din[29]_INST_0 
       (.I0(cartridge_ppu_a[0]),
        .I1(cartridge_ppu_d[5]),
        .I2(cartridge_ppu_a[1]),
        .I3(cartridge_ppu_rd_n),
        .I4(cartridge_ppu_a13_n),
        .O(bram_chr_din[29]));
  LUT5 #(
    .INIT(32'h04000404)) 
    \bram_chr_din[2]_INST_0 
       (.I0(cartridge_ppu_a[1]),
        .I1(cartridge_ppu_d[2]),
        .I2(cartridge_ppu_a[0]),
        .I3(cartridge_ppu_rd_n),
        .I4(cartridge_ppu_a13_n),
        .O(bram_chr_din[2]));
  LUT5 #(
    .INIT(32'h80008080)) 
    \bram_chr_din[30]_INST_0 
       (.I0(cartridge_ppu_a[0]),
        .I1(cartridge_ppu_d[6]),
        .I2(cartridge_ppu_a[1]),
        .I3(cartridge_ppu_rd_n),
        .I4(cartridge_ppu_a13_n),
        .O(bram_chr_din[30]));
  LUT5 #(
    .INIT(32'h80008080)) 
    \bram_chr_din[31]_INST_0 
       (.I0(cartridge_ppu_a[0]),
        .I1(cartridge_ppu_d[7]),
        .I2(cartridge_ppu_a[1]),
        .I3(cartridge_ppu_rd_n),
        .I4(cartridge_ppu_a13_n),
        .O(bram_chr_din[31]));
  LUT5 #(
    .INIT(32'h04000404)) 
    \bram_chr_din[3]_INST_0 
       (.I0(cartridge_ppu_a[1]),
        .I1(cartridge_ppu_d[3]),
        .I2(cartridge_ppu_a[0]),
        .I3(cartridge_ppu_rd_n),
        .I4(cartridge_ppu_a13_n),
        .O(bram_chr_din[3]));
  LUT5 #(
    .INIT(32'h04000404)) 
    \bram_chr_din[4]_INST_0 
       (.I0(cartridge_ppu_a[1]),
        .I1(cartridge_ppu_d[4]),
        .I2(cartridge_ppu_a[0]),
        .I3(cartridge_ppu_rd_n),
        .I4(cartridge_ppu_a13_n),
        .O(bram_chr_din[4]));
  LUT5 #(
    .INIT(32'h04000404)) 
    \bram_chr_din[5]_INST_0 
       (.I0(cartridge_ppu_a[1]),
        .I1(cartridge_ppu_d[5]),
        .I2(cartridge_ppu_a[0]),
        .I3(cartridge_ppu_rd_n),
        .I4(cartridge_ppu_a13_n),
        .O(bram_chr_din[5]));
  LUT5 #(
    .INIT(32'h04000404)) 
    \bram_chr_din[6]_INST_0 
       (.I0(cartridge_ppu_a[1]),
        .I1(cartridge_ppu_d[6]),
        .I2(cartridge_ppu_a[0]),
        .I3(cartridge_ppu_rd_n),
        .I4(cartridge_ppu_a13_n),
        .O(bram_chr_din[6]));
  LUT5 #(
    .INIT(32'h04000404)) 
    \bram_chr_din[7]_INST_0 
       (.I0(cartridge_ppu_a[1]),
        .I1(cartridge_ppu_d[7]),
        .I2(cartridge_ppu_a[0]),
        .I3(cartridge_ppu_rd_n),
        .I4(cartridge_ppu_a13_n),
        .O(bram_chr_din[7]));
  LUT5 #(
    .INIT(32'h40004040)) 
    \bram_chr_din[8]_INST_0 
       (.I0(cartridge_ppu_a[1]),
        .I1(cartridge_ppu_a[0]),
        .I2(cartridge_ppu_d[0]),
        .I3(cartridge_ppu_rd_n),
        .I4(cartridge_ppu_a13_n),
        .O(bram_chr_din[8]));
  LUT5 #(
    .INIT(32'h40004040)) 
    \bram_chr_din[9]_INST_0 
       (.I0(cartridge_ppu_a[1]),
        .I1(cartridge_ppu_a[0]),
        .I2(cartridge_ppu_d[1]),
        .I3(cartridge_ppu_rd_n),
        .I4(cartridge_ppu_a13_n),
        .O(bram_chr_din[9]));
  LUT5 #(
    .INIT(32'h04000404)) 
    \bram_prg_din[0]_INST_0 
       (.I0(cartridge_cpu_a[1]),
        .I1(cartridge_cpu_d[0]),
        .I2(cartridge_cpu_a[0]),
        .I3(cartridge_romsel_n),
        .I4(cartridge_cpu_rw),
        .O(bram_prg_din[0]));
  LUT5 #(
    .INIT(32'h40004040)) 
    \bram_prg_din[10]_INST_0 
       (.I0(cartridge_cpu_a[1]),
        .I1(cartridge_cpu_a[0]),
        .I2(cartridge_cpu_d[2]),
        .I3(cartridge_romsel_n),
        .I4(cartridge_cpu_rw),
        .O(bram_prg_din[10]));
  LUT5 #(
    .INIT(32'h40004040)) 
    \bram_prg_din[11]_INST_0 
       (.I0(cartridge_cpu_a[1]),
        .I1(cartridge_cpu_a[0]),
        .I2(cartridge_cpu_d[3]),
        .I3(cartridge_romsel_n),
        .I4(cartridge_cpu_rw),
        .O(bram_prg_din[11]));
  LUT5 #(
    .INIT(32'h40004040)) 
    \bram_prg_din[12]_INST_0 
       (.I0(cartridge_cpu_a[1]),
        .I1(cartridge_cpu_a[0]),
        .I2(cartridge_cpu_d[4]),
        .I3(cartridge_romsel_n),
        .I4(cartridge_cpu_rw),
        .O(bram_prg_din[12]));
  LUT5 #(
    .INIT(32'h40004040)) 
    \bram_prg_din[13]_INST_0 
       (.I0(cartridge_cpu_a[1]),
        .I1(cartridge_cpu_a[0]),
        .I2(cartridge_cpu_d[5]),
        .I3(cartridge_romsel_n),
        .I4(cartridge_cpu_rw),
        .O(bram_prg_din[13]));
  LUT5 #(
    .INIT(32'h40004040)) 
    \bram_prg_din[14]_INST_0 
       (.I0(cartridge_cpu_a[1]),
        .I1(cartridge_cpu_a[0]),
        .I2(cartridge_cpu_d[6]),
        .I3(cartridge_romsel_n),
        .I4(cartridge_cpu_rw),
        .O(bram_prg_din[14]));
  LUT5 #(
    .INIT(32'h40004040)) 
    \bram_prg_din[15]_INST_0 
       (.I0(cartridge_cpu_a[1]),
        .I1(cartridge_cpu_a[0]),
        .I2(cartridge_cpu_d[7]),
        .I3(cartridge_romsel_n),
        .I4(cartridge_cpu_rw),
        .O(bram_prg_din[15]));
  LUT5 #(
    .INIT(32'h20002020)) 
    \bram_prg_din[16]_INST_0 
       (.I0(cartridge_cpu_d[0]),
        .I1(cartridge_cpu_a[0]),
        .I2(cartridge_cpu_a[1]),
        .I3(cartridge_romsel_n),
        .I4(cartridge_cpu_rw),
        .O(bram_prg_din[16]));
  LUT5 #(
    .INIT(32'h20002020)) 
    \bram_prg_din[17]_INST_0 
       (.I0(cartridge_cpu_d[1]),
        .I1(cartridge_cpu_a[0]),
        .I2(cartridge_cpu_a[1]),
        .I3(cartridge_romsel_n),
        .I4(cartridge_cpu_rw),
        .O(bram_prg_din[17]));
  LUT5 #(
    .INIT(32'h20002020)) 
    \bram_prg_din[18]_INST_0 
       (.I0(cartridge_cpu_d[2]),
        .I1(cartridge_cpu_a[0]),
        .I2(cartridge_cpu_a[1]),
        .I3(cartridge_romsel_n),
        .I4(cartridge_cpu_rw),
        .O(bram_prg_din[18]));
  LUT5 #(
    .INIT(32'h20002020)) 
    \bram_prg_din[19]_INST_0 
       (.I0(cartridge_cpu_d[3]),
        .I1(cartridge_cpu_a[0]),
        .I2(cartridge_cpu_a[1]),
        .I3(cartridge_romsel_n),
        .I4(cartridge_cpu_rw),
        .O(bram_prg_din[19]));
  LUT5 #(
    .INIT(32'h04000404)) 
    \bram_prg_din[1]_INST_0 
       (.I0(cartridge_cpu_a[1]),
        .I1(cartridge_cpu_d[1]),
        .I2(cartridge_cpu_a[0]),
        .I3(cartridge_romsel_n),
        .I4(cartridge_cpu_rw),
        .O(bram_prg_din[1]));
  LUT5 #(
    .INIT(32'h20002020)) 
    \bram_prg_din[20]_INST_0 
       (.I0(cartridge_cpu_d[4]),
        .I1(cartridge_cpu_a[0]),
        .I2(cartridge_cpu_a[1]),
        .I3(cartridge_romsel_n),
        .I4(cartridge_cpu_rw),
        .O(bram_prg_din[20]));
  LUT5 #(
    .INIT(32'h20002020)) 
    \bram_prg_din[21]_INST_0 
       (.I0(cartridge_cpu_d[5]),
        .I1(cartridge_cpu_a[0]),
        .I2(cartridge_cpu_a[1]),
        .I3(cartridge_romsel_n),
        .I4(cartridge_cpu_rw),
        .O(bram_prg_din[21]));
  LUT5 #(
    .INIT(32'h20002020)) 
    \bram_prg_din[22]_INST_0 
       (.I0(cartridge_cpu_d[6]),
        .I1(cartridge_cpu_a[0]),
        .I2(cartridge_cpu_a[1]),
        .I3(cartridge_romsel_n),
        .I4(cartridge_cpu_rw),
        .O(bram_prg_din[22]));
  LUT5 #(
    .INIT(32'h20002020)) 
    \bram_prg_din[23]_INST_0 
       (.I0(cartridge_cpu_d[7]),
        .I1(cartridge_cpu_a[0]),
        .I2(cartridge_cpu_a[1]),
        .I3(cartridge_romsel_n),
        .I4(cartridge_cpu_rw),
        .O(bram_prg_din[23]));
  LUT5 #(
    .INIT(32'h80008080)) 
    \bram_prg_din[24]_INST_0 
       (.I0(cartridge_cpu_a[0]),
        .I1(cartridge_cpu_d[0]),
        .I2(cartridge_cpu_a[1]),
        .I3(cartridge_romsel_n),
        .I4(cartridge_cpu_rw),
        .O(bram_prg_din[24]));
  LUT5 #(
    .INIT(32'h80008080)) 
    \bram_prg_din[25]_INST_0 
       (.I0(cartridge_cpu_a[0]),
        .I1(cartridge_cpu_d[1]),
        .I2(cartridge_cpu_a[1]),
        .I3(cartridge_romsel_n),
        .I4(cartridge_cpu_rw),
        .O(bram_prg_din[25]));
  LUT5 #(
    .INIT(32'h80008080)) 
    \bram_prg_din[26]_INST_0 
       (.I0(cartridge_cpu_a[0]),
        .I1(cartridge_cpu_d[2]),
        .I2(cartridge_cpu_a[1]),
        .I3(cartridge_romsel_n),
        .I4(cartridge_cpu_rw),
        .O(bram_prg_din[26]));
  LUT5 #(
    .INIT(32'h80008080)) 
    \bram_prg_din[27]_INST_0 
       (.I0(cartridge_cpu_a[0]),
        .I1(cartridge_cpu_d[3]),
        .I2(cartridge_cpu_a[1]),
        .I3(cartridge_romsel_n),
        .I4(cartridge_cpu_rw),
        .O(bram_prg_din[27]));
  LUT5 #(
    .INIT(32'h80008080)) 
    \bram_prg_din[28]_INST_0 
       (.I0(cartridge_cpu_a[0]),
        .I1(cartridge_cpu_d[4]),
        .I2(cartridge_cpu_a[1]),
        .I3(cartridge_romsel_n),
        .I4(cartridge_cpu_rw),
        .O(bram_prg_din[28]));
  LUT5 #(
    .INIT(32'h80008080)) 
    \bram_prg_din[29]_INST_0 
       (.I0(cartridge_cpu_a[0]),
        .I1(cartridge_cpu_d[5]),
        .I2(cartridge_cpu_a[1]),
        .I3(cartridge_romsel_n),
        .I4(cartridge_cpu_rw),
        .O(bram_prg_din[29]));
  LUT5 #(
    .INIT(32'h04000404)) 
    \bram_prg_din[2]_INST_0 
       (.I0(cartridge_cpu_a[1]),
        .I1(cartridge_cpu_d[2]),
        .I2(cartridge_cpu_a[0]),
        .I3(cartridge_romsel_n),
        .I4(cartridge_cpu_rw),
        .O(bram_prg_din[2]));
  LUT5 #(
    .INIT(32'h80008080)) 
    \bram_prg_din[30]_INST_0 
       (.I0(cartridge_cpu_a[0]),
        .I1(cartridge_cpu_d[6]),
        .I2(cartridge_cpu_a[1]),
        .I3(cartridge_romsel_n),
        .I4(cartridge_cpu_rw),
        .O(bram_prg_din[30]));
  LUT5 #(
    .INIT(32'h80008080)) 
    \bram_prg_din[31]_INST_0 
       (.I0(cartridge_cpu_a[0]),
        .I1(cartridge_cpu_d[7]),
        .I2(cartridge_cpu_a[1]),
        .I3(cartridge_romsel_n),
        .I4(cartridge_cpu_rw),
        .O(bram_prg_din[31]));
  LUT5 #(
    .INIT(32'h04000404)) 
    \bram_prg_din[3]_INST_0 
       (.I0(cartridge_cpu_a[1]),
        .I1(cartridge_cpu_d[3]),
        .I2(cartridge_cpu_a[0]),
        .I3(cartridge_romsel_n),
        .I4(cartridge_cpu_rw),
        .O(bram_prg_din[3]));
  LUT5 #(
    .INIT(32'h04000404)) 
    \bram_prg_din[4]_INST_0 
       (.I0(cartridge_cpu_a[1]),
        .I1(cartridge_cpu_d[4]),
        .I2(cartridge_cpu_a[0]),
        .I3(cartridge_romsel_n),
        .I4(cartridge_cpu_rw),
        .O(bram_prg_din[4]));
  LUT5 #(
    .INIT(32'h04000404)) 
    \bram_prg_din[5]_INST_0 
       (.I0(cartridge_cpu_a[1]),
        .I1(cartridge_cpu_d[5]),
        .I2(cartridge_cpu_a[0]),
        .I3(cartridge_romsel_n),
        .I4(cartridge_cpu_rw),
        .O(bram_prg_din[5]));
  LUT5 #(
    .INIT(32'h04000404)) 
    \bram_prg_din[6]_INST_0 
       (.I0(cartridge_cpu_a[1]),
        .I1(cartridge_cpu_d[6]),
        .I2(cartridge_cpu_a[0]),
        .I3(cartridge_romsel_n),
        .I4(cartridge_cpu_rw),
        .O(bram_prg_din[6]));
  LUT5 #(
    .INIT(32'h04000404)) 
    \bram_prg_din[7]_INST_0 
       (.I0(cartridge_cpu_a[1]),
        .I1(cartridge_cpu_d[7]),
        .I2(cartridge_cpu_a[0]),
        .I3(cartridge_romsel_n),
        .I4(cartridge_cpu_rw),
        .O(bram_prg_din[7]));
  LUT5 #(
    .INIT(32'h40004040)) 
    \bram_prg_din[8]_INST_0 
       (.I0(cartridge_cpu_a[1]),
        .I1(cartridge_cpu_a[0]),
        .I2(cartridge_cpu_d[0]),
        .I3(cartridge_romsel_n),
        .I4(cartridge_cpu_rw),
        .O(bram_prg_din[8]));
  LUT5 #(
    .INIT(32'h40004040)) 
    \bram_prg_din[9]_INST_0 
       (.I0(cartridge_cpu_a[1]),
        .I1(cartridge_cpu_a[0]),
        .I2(cartridge_cpu_d[1]),
        .I3(cartridge_romsel_n),
        .I4(cartridge_cpu_rw),
        .O(bram_prg_din[9]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \cartridge_cpu_d[0]_INST_0 
       (.I0(cartridge_cpu_rw),
        .I1(cartridge_romsel_n),
        .I2(prg_target_byte[0]),
        .O(cartridge_cpu_d[0]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \cartridge_cpu_d[1]_INST_0 
       (.I0(cartridge_cpu_rw),
        .I1(cartridge_romsel_n),
        .I2(prg_target_byte[1]),
        .O(cartridge_cpu_d[1]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \cartridge_cpu_d[2]_INST_0 
       (.I0(cartridge_cpu_rw),
        .I1(cartridge_romsel_n),
        .I2(prg_target_byte[2]),
        .O(cartridge_cpu_d[2]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \cartridge_cpu_d[3]_INST_0 
       (.I0(cartridge_cpu_rw),
        .I1(cartridge_romsel_n),
        .I2(prg_target_byte[3]),
        .O(cartridge_cpu_d[3]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \cartridge_cpu_d[4]_INST_0 
       (.I0(cartridge_cpu_rw),
        .I1(cartridge_romsel_n),
        .I2(prg_target_byte[4]),
        .O(cartridge_cpu_d[4]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \cartridge_cpu_d[5]_INST_0 
       (.I0(cartridge_cpu_rw),
        .I1(cartridge_romsel_n),
        .I2(prg_target_byte[5]),
        .O(cartridge_cpu_d[5]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \cartridge_cpu_d[6]_INST_0 
       (.I0(cartridge_cpu_rw),
        .I1(cartridge_romsel_n),
        .I2(prg_target_byte[6]),
        .O(cartridge_cpu_d[6]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \cartridge_cpu_d[7]_INST_0 
       (.I0(cartridge_cpu_rw),
        .I1(cartridge_romsel_n),
        .I2(prg_target_byte[7]),
        .O(cartridge_cpu_d[7]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \cartridge_ppu_d[0]_INST_0 
       (.I0(cartridge_ppu_a13_n),
        .I1(cartridge_ppu_rd_n),
        .I2(chr_target_byte[0]),
        .O(cartridge_ppu_d[0]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \cartridge_ppu_d[1]_INST_0 
       (.I0(cartridge_ppu_a13_n),
        .I1(cartridge_ppu_rd_n),
        .I2(chr_target_byte[1]),
        .O(cartridge_ppu_d[1]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \cartridge_ppu_d[2]_INST_0 
       (.I0(cartridge_ppu_a13_n),
        .I1(cartridge_ppu_rd_n),
        .I2(chr_target_byte[2]),
        .O(cartridge_ppu_d[2]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \cartridge_ppu_d[3]_INST_0 
       (.I0(cartridge_ppu_a13_n),
        .I1(cartridge_ppu_rd_n),
        .I2(chr_target_byte[3]),
        .O(cartridge_ppu_d[3]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \cartridge_ppu_d[4]_INST_0 
       (.I0(cartridge_ppu_a13_n),
        .I1(cartridge_ppu_rd_n),
        .I2(chr_target_byte[4]),
        .O(cartridge_ppu_d[4]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \cartridge_ppu_d[5]_INST_0 
       (.I0(cartridge_ppu_a13_n),
        .I1(cartridge_ppu_rd_n),
        .I2(chr_target_byte[5]),
        .O(cartridge_ppu_d[5]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \cartridge_ppu_d[6]_INST_0 
       (.I0(cartridge_ppu_a13_n),
        .I1(cartridge_ppu_rd_n),
        .I2(chr_target_byte[6]),
        .O(cartridge_ppu_d[6]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \cartridge_ppu_d[7]_INST_0 
       (.I0(cartridge_ppu_a13_n),
        .I1(cartridge_ppu_rd_n),
        .I2(chr_target_byte[7]),
        .O(cartridge_ppu_d[7]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \temp_cpu_data[0]_INST_0 
       (.I0(cartridge_cpu_rw),
        .I1(cartridge_romsel_n),
        .I2(prg_target_byte[0]),
        .O(temp_cpu_data[0]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \temp_cpu_data[0]_INST_0_i_1 
       (.I0(bram_prg_dout[24]),
        .I1(bram_prg_dout[8]),
        .I2(cartridge_cpu_a[0]),
        .I3(bram_prg_dout[16]),
        .I4(cartridge_cpu_a[1]),
        .I5(bram_prg_dout[0]),
        .O(prg_target_byte[0]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \temp_cpu_data[1]_INST_0 
       (.I0(cartridge_cpu_rw),
        .I1(cartridge_romsel_n),
        .I2(prg_target_byte[1]),
        .O(temp_cpu_data[1]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \temp_cpu_data[1]_INST_0_i_1 
       (.I0(bram_prg_dout[25]),
        .I1(bram_prg_dout[9]),
        .I2(cartridge_cpu_a[0]),
        .I3(bram_prg_dout[17]),
        .I4(cartridge_cpu_a[1]),
        .I5(bram_prg_dout[1]),
        .O(prg_target_byte[1]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \temp_cpu_data[2]_INST_0 
       (.I0(cartridge_cpu_rw),
        .I1(cartridge_romsel_n),
        .I2(prg_target_byte[2]),
        .O(temp_cpu_data[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \temp_cpu_data[2]_INST_0_i_1 
       (.I0(bram_prg_dout[26]),
        .I1(bram_prg_dout[10]),
        .I2(cartridge_cpu_a[0]),
        .I3(bram_prg_dout[18]),
        .I4(cartridge_cpu_a[1]),
        .I5(bram_prg_dout[2]),
        .O(prg_target_byte[2]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \temp_cpu_data[3]_INST_0 
       (.I0(cartridge_cpu_rw),
        .I1(cartridge_romsel_n),
        .I2(prg_target_byte[3]),
        .O(temp_cpu_data[3]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \temp_cpu_data[3]_INST_0_i_1 
       (.I0(bram_prg_dout[27]),
        .I1(bram_prg_dout[11]),
        .I2(cartridge_cpu_a[0]),
        .I3(bram_prg_dout[19]),
        .I4(cartridge_cpu_a[1]),
        .I5(bram_prg_dout[3]),
        .O(prg_target_byte[3]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \temp_cpu_data[4]_INST_0 
       (.I0(cartridge_cpu_rw),
        .I1(cartridge_romsel_n),
        .I2(prg_target_byte[4]),
        .O(temp_cpu_data[4]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \temp_cpu_data[4]_INST_0_i_1 
       (.I0(bram_prg_dout[28]),
        .I1(bram_prg_dout[12]),
        .I2(cartridge_cpu_a[0]),
        .I3(bram_prg_dout[20]),
        .I4(cartridge_cpu_a[1]),
        .I5(bram_prg_dout[4]),
        .O(prg_target_byte[4]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \temp_cpu_data[5]_INST_0 
       (.I0(cartridge_cpu_rw),
        .I1(cartridge_romsel_n),
        .I2(prg_target_byte[5]),
        .O(temp_cpu_data[5]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \temp_cpu_data[5]_INST_0_i_1 
       (.I0(bram_prg_dout[29]),
        .I1(bram_prg_dout[13]),
        .I2(cartridge_cpu_a[0]),
        .I3(bram_prg_dout[21]),
        .I4(cartridge_cpu_a[1]),
        .I5(bram_prg_dout[5]),
        .O(prg_target_byte[5]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \temp_cpu_data[6]_INST_0 
       (.I0(cartridge_cpu_rw),
        .I1(cartridge_romsel_n),
        .I2(prg_target_byte[6]),
        .O(temp_cpu_data[6]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \temp_cpu_data[6]_INST_0_i_1 
       (.I0(bram_prg_dout[30]),
        .I1(bram_prg_dout[14]),
        .I2(cartridge_cpu_a[0]),
        .I3(bram_prg_dout[22]),
        .I4(cartridge_cpu_a[1]),
        .I5(bram_prg_dout[6]),
        .O(prg_target_byte[6]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \temp_cpu_data[7]_INST_0 
       (.I0(cartridge_cpu_rw),
        .I1(cartridge_romsel_n),
        .I2(prg_target_byte[7]),
        .O(temp_cpu_data[7]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \temp_cpu_data[7]_INST_0_i_1 
       (.I0(bram_prg_dout[31]),
        .I1(bram_prg_dout[15]),
        .I2(cartridge_cpu_a[0]),
        .I3(bram_prg_dout[23]),
        .I4(cartridge_cpu_a[1]),
        .I5(bram_prg_dout[7]),
        .O(prg_target_byte[7]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \temp_ppu_data[0]_INST_0 
       (.I0(cartridge_ppu_a13_n),
        .I1(cartridge_ppu_rd_n),
        .I2(chr_target_byte[0]),
        .O(temp_ppu_data[0]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \temp_ppu_data[0]_INST_0_i_1 
       (.I0(bram_chr_dout[24]),
        .I1(bram_chr_dout[8]),
        .I2(cartridge_ppu_a[0]),
        .I3(bram_chr_dout[16]),
        .I4(cartridge_ppu_a[1]),
        .I5(bram_chr_dout[0]),
        .O(chr_target_byte[0]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \temp_ppu_data[1]_INST_0 
       (.I0(cartridge_ppu_a13_n),
        .I1(cartridge_ppu_rd_n),
        .I2(chr_target_byte[1]),
        .O(temp_ppu_data[1]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \temp_ppu_data[1]_INST_0_i_1 
       (.I0(bram_chr_dout[25]),
        .I1(bram_chr_dout[9]),
        .I2(cartridge_ppu_a[0]),
        .I3(bram_chr_dout[17]),
        .I4(cartridge_ppu_a[1]),
        .I5(bram_chr_dout[1]),
        .O(chr_target_byte[1]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \temp_ppu_data[2]_INST_0 
       (.I0(cartridge_ppu_a13_n),
        .I1(cartridge_ppu_rd_n),
        .I2(chr_target_byte[2]),
        .O(temp_ppu_data[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \temp_ppu_data[2]_INST_0_i_1 
       (.I0(bram_chr_dout[26]),
        .I1(bram_chr_dout[10]),
        .I2(cartridge_ppu_a[0]),
        .I3(bram_chr_dout[18]),
        .I4(cartridge_ppu_a[1]),
        .I5(bram_chr_dout[2]),
        .O(chr_target_byte[2]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \temp_ppu_data[3]_INST_0 
       (.I0(cartridge_ppu_a13_n),
        .I1(cartridge_ppu_rd_n),
        .I2(chr_target_byte[3]),
        .O(temp_ppu_data[3]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \temp_ppu_data[3]_INST_0_i_1 
       (.I0(bram_chr_dout[27]),
        .I1(bram_chr_dout[11]),
        .I2(cartridge_ppu_a[0]),
        .I3(bram_chr_dout[19]),
        .I4(cartridge_ppu_a[1]),
        .I5(bram_chr_dout[3]),
        .O(chr_target_byte[3]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \temp_ppu_data[4]_INST_0 
       (.I0(cartridge_ppu_a13_n),
        .I1(cartridge_ppu_rd_n),
        .I2(chr_target_byte[4]),
        .O(temp_ppu_data[4]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \temp_ppu_data[4]_INST_0_i_1 
       (.I0(bram_chr_dout[28]),
        .I1(bram_chr_dout[12]),
        .I2(cartridge_ppu_a[0]),
        .I3(bram_chr_dout[20]),
        .I4(cartridge_ppu_a[1]),
        .I5(bram_chr_dout[4]),
        .O(chr_target_byte[4]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \temp_ppu_data[5]_INST_0 
       (.I0(cartridge_ppu_a13_n),
        .I1(cartridge_ppu_rd_n),
        .I2(chr_target_byte[5]),
        .O(temp_ppu_data[5]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \temp_ppu_data[5]_INST_0_i_1 
       (.I0(bram_chr_dout[29]),
        .I1(bram_chr_dout[13]),
        .I2(cartridge_ppu_a[0]),
        .I3(bram_chr_dout[21]),
        .I4(cartridge_ppu_a[1]),
        .I5(bram_chr_dout[5]),
        .O(chr_target_byte[5]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \temp_ppu_data[6]_INST_0 
       (.I0(cartridge_ppu_a13_n),
        .I1(cartridge_ppu_rd_n),
        .I2(chr_target_byte[6]),
        .O(temp_ppu_data[6]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \temp_ppu_data[6]_INST_0_i_1 
       (.I0(bram_chr_dout[30]),
        .I1(bram_chr_dout[14]),
        .I2(cartridge_ppu_a[0]),
        .I3(bram_chr_dout[22]),
        .I4(cartridge_ppu_a[1]),
        .I5(bram_chr_dout[6]),
        .O(chr_target_byte[6]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \temp_ppu_data[7]_INST_0 
       (.I0(cartridge_ppu_a13_n),
        .I1(cartridge_ppu_rd_n),
        .I2(chr_target_byte[7]),
        .O(temp_ppu_data[7]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \temp_ppu_data[7]_INST_0_i_1 
       (.I0(bram_chr_dout[31]),
        .I1(bram_chr_dout[15]),
        .I2(cartridge_ppu_a[0]),
        .I3(bram_chr_dout[23]),
        .I4(cartridge_ppu_a[1]),
        .I5(bram_chr_dout[7]),
        .O(chr_target_byte[7]));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
