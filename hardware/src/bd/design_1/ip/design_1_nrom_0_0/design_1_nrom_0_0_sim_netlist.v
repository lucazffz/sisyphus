// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Sun Mar 22 17:25:43 2026
// Host        : lucazs-desktop running 64-bit unknown
// Command     : write_verilog -force -mode funcsim
//               /home/lucaz/Projects/sisyphus/hardware/src/bd/design_1/ip/design_1_nrom_0_0/design_1_nrom_0_0_sim_netlist.v
// Design      : design_1_nrom_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg484-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_nrom_0_0,nrom,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "nrom,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module design_1_nrom_0_0
   (s_mapper_ciram_a10,
    s_mapper_ppu_rd_n,
    s_mapper_irq_n,
    s_mapper_cpu_addr,
    s_mapper_ppu_addr,
    s_mapper_ppu_a13_n,
    s_mapper_ciram_ce_n,
    s_mapper_romsel_n,
    s_mapper_cpu_d_tx_en,
    s_mapper_ppu_d_tx_en,
    prg_addr,
    prg_we,
    prg_en,
    chr_addr,
    chr_we,
    chr_en);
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

  wire \<const0> ;
  wire \<const1> ;
  wire prg_en;
  wire [13:0]s_mapper_cpu_addr;
  wire s_mapper_ppu_a13_n;
  wire [12:0]s_mapper_ppu_addr;
  wire s_mapper_ppu_d_tx_en;
  wire s_mapper_ppu_rd_n;
  wire s_mapper_romsel_n;

  assign chr_addr[12:0] = s_mapper_ppu_addr;
  assign chr_en = s_mapper_ppu_a13_n;
  assign chr_we = \<const0> ;
  assign prg_addr[13:0] = s_mapper_cpu_addr;
  assign prg_we = \<const0> ;
  assign s_mapper_ciram_a10 = s_mapper_ppu_addr[10];
  assign s_mapper_ciram_ce_n = s_mapper_ppu_a13_n;
  assign s_mapper_cpu_d_tx_en = prg_en;
  assign s_mapper_irq_n = \<const1> ;
  GND GND
       (.G(\<const0> ));
  VCC VCC
       (.P(\<const1> ));
  LUT1 #(
    .INIT(2'h1)) 
    prg_en_INST_0
       (.I0(s_mapper_romsel_n),
        .O(prg_en));
  LUT2 #(
    .INIT(4'h2)) 
    s_mapper_ppu_d_tx_en_INST_0
       (.I0(s_mapper_ppu_a13_n),
        .I1(s_mapper_ppu_rd_n),
        .O(s_mapper_ppu_d_tx_en));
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
