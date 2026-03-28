//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
//Date        : Sat Mar 28 22:01:46 2026
//Host        : lucazs-desktop running 64-bit unknown
//Command     : generate_target design_1.bd
//Design      : design_1
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module cartridge_imp_13YHPQD
   (S_AXI_CHR_araddr,
    S_AXI_CHR_arburst,
    S_AXI_CHR_arcache,
    S_AXI_CHR_arlen,
    S_AXI_CHR_arlock,
    S_AXI_CHR_arprot,
    S_AXI_CHR_arready,
    S_AXI_CHR_arsize,
    S_AXI_CHR_arvalid,
    S_AXI_CHR_awaddr,
    S_AXI_CHR_awburst,
    S_AXI_CHR_awcache,
    S_AXI_CHR_awlen,
    S_AXI_CHR_awlock,
    S_AXI_CHR_awprot,
    S_AXI_CHR_awready,
    S_AXI_CHR_awsize,
    S_AXI_CHR_awvalid,
    S_AXI_CHR_bready,
    S_AXI_CHR_bresp,
    S_AXI_CHR_bvalid,
    S_AXI_CHR_rdata,
    S_AXI_CHR_rlast,
    S_AXI_CHR_rready,
    S_AXI_CHR_rresp,
    S_AXI_CHR_rvalid,
    S_AXI_CHR_wdata,
    S_AXI_CHR_wlast,
    S_AXI_CHR_wready,
    S_AXI_CHR_wstrb,
    S_AXI_CHR_wvalid,
    S_AXI_PRG_araddr,
    S_AXI_PRG_arburst,
    S_AXI_PRG_arcache,
    S_AXI_PRG_arlen,
    S_AXI_PRG_arlock,
    S_AXI_PRG_arprot,
    S_AXI_PRG_arready,
    S_AXI_PRG_arsize,
    S_AXI_PRG_arvalid,
    S_AXI_PRG_awaddr,
    S_AXI_PRG_awburst,
    S_AXI_PRG_awcache,
    S_AXI_PRG_awlen,
    S_AXI_PRG_awlock,
    S_AXI_PRG_awprot,
    S_AXI_PRG_awready,
    S_AXI_PRG_awsize,
    S_AXI_PRG_awvalid,
    S_AXI_PRG_bready,
    S_AXI_PRG_bresp,
    S_AXI_PRG_bvalid,
    S_AXI_PRG_rdata,
    S_AXI_PRG_rlast,
    S_AXI_PRG_rready,
    S_AXI_PRG_rresp,
    S_AXI_PRG_rvalid,
    S_AXI_PRG_wdata,
    S_AXI_PRG_wlast,
    S_AXI_PRG_wready,
    S_AXI_PRG_wstrb,
    S_AXI_PRG_wvalid,
    led,
    s_axi_aclk,
    s_axi_aresetn,
    s_mapper_cpu_addr_0);
  input [14:0]S_AXI_CHR_araddr;
  input [1:0]S_AXI_CHR_arburst;
  input [3:0]S_AXI_CHR_arcache;
  input [7:0]S_AXI_CHR_arlen;
  input S_AXI_CHR_arlock;
  input [2:0]S_AXI_CHR_arprot;
  output S_AXI_CHR_arready;
  input [2:0]S_AXI_CHR_arsize;
  input S_AXI_CHR_arvalid;
  input [14:0]S_AXI_CHR_awaddr;
  input [1:0]S_AXI_CHR_awburst;
  input [3:0]S_AXI_CHR_awcache;
  input [7:0]S_AXI_CHR_awlen;
  input S_AXI_CHR_awlock;
  input [2:0]S_AXI_CHR_awprot;
  output S_AXI_CHR_awready;
  input [2:0]S_AXI_CHR_awsize;
  input S_AXI_CHR_awvalid;
  input S_AXI_CHR_bready;
  output [1:0]S_AXI_CHR_bresp;
  output S_AXI_CHR_bvalid;
  output [31:0]S_AXI_CHR_rdata;
  output S_AXI_CHR_rlast;
  input S_AXI_CHR_rready;
  output [1:0]S_AXI_CHR_rresp;
  output S_AXI_CHR_rvalid;
  input [31:0]S_AXI_CHR_wdata;
  input S_AXI_CHR_wlast;
  output S_AXI_CHR_wready;
  input [3:0]S_AXI_CHR_wstrb;
  input S_AXI_CHR_wvalid;
  input [14:0]S_AXI_PRG_araddr;
  input [1:0]S_AXI_PRG_arburst;
  input [3:0]S_AXI_PRG_arcache;
  input [7:0]S_AXI_PRG_arlen;
  input S_AXI_PRG_arlock;
  input [2:0]S_AXI_PRG_arprot;
  output S_AXI_PRG_arready;
  input [2:0]S_AXI_PRG_arsize;
  input S_AXI_PRG_arvalid;
  input [14:0]S_AXI_PRG_awaddr;
  input [1:0]S_AXI_PRG_awburst;
  input [3:0]S_AXI_PRG_awcache;
  input [7:0]S_AXI_PRG_awlen;
  input S_AXI_PRG_awlock;
  input [2:0]S_AXI_PRG_awprot;
  output S_AXI_PRG_awready;
  input [2:0]S_AXI_PRG_awsize;
  input S_AXI_PRG_awvalid;
  input S_AXI_PRG_bready;
  output [1:0]S_AXI_PRG_bresp;
  output S_AXI_PRG_bvalid;
  output [31:0]S_AXI_PRG_rdata;
  output S_AXI_PRG_rlast;
  input S_AXI_PRG_rready;
  output [1:0]S_AXI_PRG_rresp;
  output S_AXI_PRG_rvalid;
  input [31:0]S_AXI_PRG_wdata;
  input S_AXI_PRG_wlast;
  output S_AXI_PRG_wready;
  input [3:0]S_AXI_PRG_wstrb;
  input S_AXI_PRG_wvalid;
  output [7:0]led;
  input s_axi_aclk;
  input s_axi_aresetn;
  input [7:0]s_mapper_cpu_addr_0;

  wire [14:0]S_AXI_CHR_araddr;
  wire [1:0]S_AXI_CHR_arburst;
  wire [3:0]S_AXI_CHR_arcache;
  wire [7:0]S_AXI_CHR_arlen;
  wire S_AXI_CHR_arlock;
  wire [2:0]S_AXI_CHR_arprot;
  wire S_AXI_CHR_arready;
  wire [2:0]S_AXI_CHR_arsize;
  wire S_AXI_CHR_arvalid;
  wire [14:0]S_AXI_CHR_awaddr;
  wire [1:0]S_AXI_CHR_awburst;
  wire [3:0]S_AXI_CHR_awcache;
  wire [7:0]S_AXI_CHR_awlen;
  wire S_AXI_CHR_awlock;
  wire [2:0]S_AXI_CHR_awprot;
  wire S_AXI_CHR_awready;
  wire [2:0]S_AXI_CHR_awsize;
  wire S_AXI_CHR_awvalid;
  wire S_AXI_CHR_bready;
  wire [1:0]S_AXI_CHR_bresp;
  wire S_AXI_CHR_bvalid;
  wire [31:0]S_AXI_CHR_rdata;
  wire S_AXI_CHR_rlast;
  wire S_AXI_CHR_rready;
  wire [1:0]S_AXI_CHR_rresp;
  wire S_AXI_CHR_rvalid;
  wire [31:0]S_AXI_CHR_wdata;
  wire S_AXI_CHR_wlast;
  wire S_AXI_CHR_wready;
  wire [3:0]S_AXI_CHR_wstrb;
  wire S_AXI_CHR_wvalid;
  wire [14:0]S_AXI_PRG_araddr;
  wire [1:0]S_AXI_PRG_arburst;
  wire [3:0]S_AXI_PRG_arcache;
  wire [7:0]S_AXI_PRG_arlen;
  wire S_AXI_PRG_arlock;
  wire [2:0]S_AXI_PRG_arprot;
  wire S_AXI_PRG_arready;
  wire [2:0]S_AXI_PRG_arsize;
  wire S_AXI_PRG_arvalid;
  wire [14:0]S_AXI_PRG_awaddr;
  wire [1:0]S_AXI_PRG_awburst;
  wire [3:0]S_AXI_PRG_awcache;
  wire [7:0]S_AXI_PRG_awlen;
  wire S_AXI_PRG_awlock;
  wire [2:0]S_AXI_PRG_awprot;
  wire S_AXI_PRG_awready;
  wire [2:0]S_AXI_PRG_awsize;
  wire S_AXI_PRG_awvalid;
  wire S_AXI_PRG_bready;
  wire [1:0]S_AXI_PRG_bresp;
  wire S_AXI_PRG_bvalid;
  wire [31:0]S_AXI_PRG_rdata;
  wire S_AXI_PRG_rlast;
  wire S_AXI_PRG_rready;
  wire [1:0]S_AXI_PRG_rresp;
  wire S_AXI_PRG_rvalid;
  wire [31:0]S_AXI_PRG_wdata;
  wire S_AXI_PRG_wlast;
  wire S_AXI_PRG_wready;
  wire [3:0]S_AXI_PRG_wstrb;
  wire S_AXI_PRG_wvalid;
  wire [14:0]axi_bram_ctrl_0_BRAM_PORTA_ADDR;
  wire axi_bram_ctrl_0_BRAM_PORTA_CLK;
  wire [31:0]axi_bram_ctrl_0_BRAM_PORTA_DIN;
  wire [31:0]axi_bram_ctrl_0_BRAM_PORTA_DOUT;
  wire axi_bram_ctrl_0_BRAM_PORTA_EN;
  wire axi_bram_ctrl_0_BRAM_PORTA_RST;
  wire [3:0]axi_bram_ctrl_0_BRAM_PORTA_WE;
  wire [14:0]axi_bram_ctrl_1_BRAM_PORTA_ADDR;
  wire axi_bram_ctrl_1_BRAM_PORTA_CLK;
  wire [31:0]axi_bram_ctrl_1_BRAM_PORTA_DIN;
  wire [31:0]axi_bram_ctrl_1_BRAM_PORTA_DOUT;
  wire axi_bram_ctrl_1_BRAM_PORTA_EN;
  wire axi_bram_ctrl_1_BRAM_PORTA_RST;
  wire [3:0]axi_bram_ctrl_1_BRAM_PORTA_WE;
  wire [0:0]ilconstant_0_dout;
  wire [3:0]ilslice_0_Dout;
  wire [3:0]ilslice_1_Dout;
  wire [7:0]led;
  wire [12:0]mapper_wrapper_0_BRAM_CHR_ADDR;
  wire mapper_wrapper_0_BRAM_CHR_CLK;
  wire [31:0]mapper_wrapper_0_BRAM_CHR_DIN;
  wire [31:0]mapper_wrapper_0_BRAM_CHR_DOUT;
  wire mapper_wrapper_0_BRAM_CHR_EN;
  wire mapper_wrapper_0_BRAM_CHR_RST;
  wire [3:0]mapper_wrapper_0_BRAM_CHR_WE;
  wire [12:0]mapper_wrapper_0_BRAM_PRG_ADDR;
  wire mapper_wrapper_0_BRAM_PRG_CLK;
  wire [31:0]mapper_wrapper_0_BRAM_PRG_DIN;
  wire [31:0]mapper_wrapper_0_BRAM_PRG_DOUT;
  wire mapper_wrapper_0_BRAM_PRG_EN;
  wire mapper_wrapper_0_BRAM_PRG_RST;
  wire [3:0]mapper_wrapper_0_BRAM_PRG_WE;
  wire [7:0]mapper_wrapper_0_temp_cpu_data;
  wire [7:0]mapper_wrapper_0_temp_ppu_data;
  wire s_axi_aclk;
  wire s_axi_aresetn;
  wire [7:0]s_mapper_cpu_addr_0;

  (* BMM_INFO_ADDRESS_SPACE = "byte  0x42000000 32 > design_1 cartridge/axi_bram_ctrl_chr_bram" *) 
  (* KEEP_HIERARCHY = "YES" *) 
  design_1_axi_bram_ctrl_0_2 axi_bram_ctrl_chr
       (.bram_addr_a(axi_bram_ctrl_1_BRAM_PORTA_ADDR),
        .bram_clk_a(axi_bram_ctrl_1_BRAM_PORTA_CLK),
        .bram_en_a(axi_bram_ctrl_1_BRAM_PORTA_EN),
        .bram_rddata_a(axi_bram_ctrl_1_BRAM_PORTA_DOUT),
        .bram_rst_a(axi_bram_ctrl_1_BRAM_PORTA_RST),
        .bram_we_a(axi_bram_ctrl_1_BRAM_PORTA_WE),
        .bram_wrdata_a(axi_bram_ctrl_1_BRAM_PORTA_DIN),
        .s_axi_aclk(s_axi_aclk),
        .s_axi_araddr(S_AXI_CHR_araddr),
        .s_axi_arburst(S_AXI_CHR_arburst),
        .s_axi_arcache(S_AXI_CHR_arcache),
        .s_axi_aresetn(s_axi_aresetn),
        .s_axi_arlen(S_AXI_CHR_arlen),
        .s_axi_arlock(S_AXI_CHR_arlock),
        .s_axi_arprot(S_AXI_CHR_arprot),
        .s_axi_arready(S_AXI_CHR_arready),
        .s_axi_arsize(S_AXI_CHR_arsize),
        .s_axi_arvalid(S_AXI_CHR_arvalid),
        .s_axi_awaddr(S_AXI_CHR_awaddr),
        .s_axi_awburst(S_AXI_CHR_awburst),
        .s_axi_awcache(S_AXI_CHR_awcache),
        .s_axi_awlen(S_AXI_CHR_awlen),
        .s_axi_awlock(S_AXI_CHR_awlock),
        .s_axi_awprot(S_AXI_CHR_awprot),
        .s_axi_awready(S_AXI_CHR_awready),
        .s_axi_awsize(S_AXI_CHR_awsize),
        .s_axi_awvalid(S_AXI_CHR_awvalid),
        .s_axi_bready(S_AXI_CHR_bready),
        .s_axi_bresp(S_AXI_CHR_bresp),
        .s_axi_bvalid(S_AXI_CHR_bvalid),
        .s_axi_rdata(S_AXI_CHR_rdata),
        .s_axi_rlast(S_AXI_CHR_rlast),
        .s_axi_rready(S_AXI_CHR_rready),
        .s_axi_rresp(S_AXI_CHR_rresp),
        .s_axi_rvalid(S_AXI_CHR_rvalid),
        .s_axi_wdata(S_AXI_CHR_wdata),
        .s_axi_wlast(S_AXI_CHR_wlast),
        .s_axi_wready(S_AXI_CHR_wready),
        .s_axi_wstrb(S_AXI_CHR_wstrb),
        .s_axi_wvalid(S_AXI_CHR_wvalid));
  design_1_axi_bram_ctrl_0_bram_1 axi_bram_ctrl_chr_bram
       (.addra({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,axi_bram_ctrl_1_BRAM_PORTA_ADDR}),
        .addrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,mapper_wrapper_0_BRAM_CHR_ADDR}),
        .clka(axi_bram_ctrl_1_BRAM_PORTA_CLK),
        .clkb(mapper_wrapper_0_BRAM_CHR_CLK),
        .dina(axi_bram_ctrl_1_BRAM_PORTA_DIN),
        .dinb(mapper_wrapper_0_BRAM_CHR_DIN),
        .douta(axi_bram_ctrl_1_BRAM_PORTA_DOUT),
        .doutb(mapper_wrapper_0_BRAM_CHR_DOUT),
        .ena(axi_bram_ctrl_1_BRAM_PORTA_EN),
        .enb(mapper_wrapper_0_BRAM_CHR_EN),
        .rsta(axi_bram_ctrl_1_BRAM_PORTA_RST),
        .rstb(mapper_wrapper_0_BRAM_CHR_RST),
        .wea(axi_bram_ctrl_1_BRAM_PORTA_WE),
        .web(mapper_wrapper_0_BRAM_CHR_WE));
  (* BMM_INFO_ADDRESS_SPACE = "byte  0x40000000 32 > design_1 cartridge/axi_bram_ctrl_prg_bram" *) 
  (* KEEP_HIERARCHY = "YES" *) 
  design_1_axi_bram_ctrl_0_0 axi_bram_ctrl_prg
       (.bram_addr_a(axi_bram_ctrl_0_BRAM_PORTA_ADDR),
        .bram_clk_a(axi_bram_ctrl_0_BRAM_PORTA_CLK),
        .bram_en_a(axi_bram_ctrl_0_BRAM_PORTA_EN),
        .bram_rddata_a(axi_bram_ctrl_0_BRAM_PORTA_DOUT),
        .bram_rst_a(axi_bram_ctrl_0_BRAM_PORTA_RST),
        .bram_we_a(axi_bram_ctrl_0_BRAM_PORTA_WE),
        .bram_wrdata_a(axi_bram_ctrl_0_BRAM_PORTA_DIN),
        .s_axi_aclk(s_axi_aclk),
        .s_axi_araddr(S_AXI_PRG_araddr),
        .s_axi_arburst(S_AXI_PRG_arburst),
        .s_axi_arcache(S_AXI_PRG_arcache),
        .s_axi_aresetn(s_axi_aresetn),
        .s_axi_arlen(S_AXI_PRG_arlen),
        .s_axi_arlock(S_AXI_PRG_arlock),
        .s_axi_arprot(S_AXI_PRG_arprot),
        .s_axi_arready(S_AXI_PRG_arready),
        .s_axi_arsize(S_AXI_PRG_arsize),
        .s_axi_arvalid(S_AXI_PRG_arvalid),
        .s_axi_awaddr(S_AXI_PRG_awaddr),
        .s_axi_awburst(S_AXI_PRG_awburst),
        .s_axi_awcache(S_AXI_PRG_awcache),
        .s_axi_awlen(S_AXI_PRG_awlen),
        .s_axi_awlock(S_AXI_PRG_awlock),
        .s_axi_awprot(S_AXI_PRG_awprot),
        .s_axi_awready(S_AXI_PRG_awready),
        .s_axi_awsize(S_AXI_PRG_awsize),
        .s_axi_awvalid(S_AXI_PRG_awvalid),
        .s_axi_bready(S_AXI_PRG_bready),
        .s_axi_bresp(S_AXI_PRG_bresp),
        .s_axi_bvalid(S_AXI_PRG_bvalid),
        .s_axi_rdata(S_AXI_PRG_rdata),
        .s_axi_rlast(S_AXI_PRG_rlast),
        .s_axi_rready(S_AXI_PRG_rready),
        .s_axi_rresp(S_AXI_PRG_rresp),
        .s_axi_rvalid(S_AXI_PRG_rvalid),
        .s_axi_wdata(S_AXI_PRG_wdata),
        .s_axi_wlast(S_AXI_PRG_wlast),
        .s_axi_wready(S_AXI_PRG_wready),
        .s_axi_wstrb(S_AXI_PRG_wstrb),
        .s_axi_wvalid(S_AXI_PRG_wvalid));
  design_1_axi_bram_ctrl_0_bram_0 axi_bram_ctrl_prg_bram
       (.addra({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,axi_bram_ctrl_0_BRAM_PORTA_ADDR}),
        .addrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,mapper_wrapper_0_BRAM_PRG_ADDR}),
        .clka(axi_bram_ctrl_0_BRAM_PORTA_CLK),
        .clkb(mapper_wrapper_0_BRAM_PRG_CLK),
        .dina(axi_bram_ctrl_0_BRAM_PORTA_DIN),
        .dinb(mapper_wrapper_0_BRAM_PRG_DIN),
        .douta(axi_bram_ctrl_0_BRAM_PORTA_DOUT),
        .doutb(mapper_wrapper_0_BRAM_PRG_DOUT),
        .ena(axi_bram_ctrl_0_BRAM_PORTA_EN),
        .enb(mapper_wrapper_0_BRAM_PRG_EN),
        .rsta(axi_bram_ctrl_0_BRAM_PORTA_RST),
        .rstb(mapper_wrapper_0_BRAM_PRG_RST),
        .wea(axi_bram_ctrl_0_BRAM_PORTA_WE),
        .web(mapper_wrapper_0_BRAM_PRG_WE));
  assign led = {ilslice_1_Dout, ilslice_0_Dout};
  assign ilconstant_0_dout = 1'h0;
  assign ilslice_0_Dout = mapper_wrapper_0_temp_cpu_data[3:0];
  assign ilslice_1_Dout = mapper_wrapper_0_temp_ppu_data[3:0];
  design_1_mapper_wrapper_0_1 mapper_wrapper_0
       (.bram_chr_addr(mapper_wrapper_0_BRAM_CHR_ADDR),
        .bram_chr_clk(mapper_wrapper_0_BRAM_CHR_CLK),
        .bram_chr_din(mapper_wrapper_0_BRAM_CHR_DIN),
        .bram_chr_dout(mapper_wrapper_0_BRAM_CHR_DOUT),
        .bram_chr_en(mapper_wrapper_0_BRAM_CHR_EN),
        .bram_chr_rst(mapper_wrapper_0_BRAM_CHR_RST),
        .bram_chr_we(mapper_wrapper_0_BRAM_CHR_WE),
        .bram_prg_addr(mapper_wrapper_0_BRAM_PRG_ADDR),
        .bram_prg_clk(mapper_wrapper_0_BRAM_PRG_CLK),
        .bram_prg_din(mapper_wrapper_0_BRAM_PRG_DIN),
        .bram_prg_dout(mapper_wrapper_0_BRAM_PRG_DOUT),
        .bram_prg_en(mapper_wrapper_0_BRAM_PRG_EN),
        .bram_prg_rst(mapper_wrapper_0_BRAM_PRG_RST),
        .bram_prg_we(mapper_wrapper_0_BRAM_PRG_WE),
        .cartridge_cpu_a({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,s_mapper_cpu_addr_0}),
        .cartridge_cpu_rw(1'b1),
        .cartridge_m2(1'b0),
        .cartridge_ppu_a({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,s_mapper_cpu_addr_0}),
        .cartridge_ppu_a13_n(1'b1),
        .cartridge_ppu_rd_n(ilconstant_0_dout),
        .cartridge_ppu_wr_n(1'b1),
        .cartridge_romsel_n(ilconstant_0_dout),
        .cartridge_system_clk(1'b0),
        .clk(s_axi_aclk),
        .temp_cpu_data(mapper_wrapper_0_temp_cpu_data),
        .temp_ppu_data(mapper_wrapper_0_temp_ppu_data));
endmodule

(* CORE_GENERATION_INFO = "design_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_1,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=13,numReposBlks=12,numNonXlnxBlks=0,numHierBlks=1,maxHierDepth=1,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=1,numPkgbdBlks=0,bdsource=USER,da_axi4_cnt=4,da_board_cnt=4,da_bram_cntlr_cnt=6,da_clkrst_cnt=5,da_ps7_cnt=1,synth_mode=Hierarchical}" *) (* HW_HANDOFF = "design_1.hwdef" *) 
module design_1
   (DDR_addr,
    DDR_ba,
    DDR_cas_n,
    DDR_ck_n,
    DDR_ck_p,
    DDR_cke,
    DDR_cs_n,
    DDR_dm,
    DDR_dq,
    DDR_dqs_n,
    DDR_dqs_p,
    DDR_odt,
    DDR_ras_n,
    DDR_reset_n,
    DDR_we_n,
    FIXED_IO_ddr_vrn,
    FIXED_IO_ddr_vrp,
    FIXED_IO_mio,
    FIXED_IO_ps_clk,
    FIXED_IO_ps_porb,
    FIXED_IO_ps_srstb,
    led,
    sw);
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR ADDR" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DDR, AXI_ARBITRATION_SCHEME TDM, BURST_LENGTH 8, CAN_DEBUG false, CAS_LATENCY 11, CAS_WRITE_LATENCY 11, CS_ENABLED true, DATA_MASK_ENABLED true, DATA_WIDTH 8, MEMORY_TYPE COMPONENTS, MEM_ADDR_MAP ROW_COLUMN_BANK, SLOT Single, TIMEPERIOD_PS 1250" *) inout [14:0]DDR_addr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR BA" *) inout [2:0]DDR_ba;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CAS_N" *) inout DDR_cas_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CK_N" *) inout DDR_ck_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CK_P" *) inout DDR_ck_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CKE" *) inout DDR_cke;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CS_N" *) inout DDR_cs_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR DM" *) inout [3:0]DDR_dm;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR DQ" *) inout [31:0]DDR_dq;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR DQS_N" *) inout [3:0]DDR_dqs_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR DQS_P" *) inout [3:0]DDR_dqs_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR ODT" *) inout DDR_odt;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR RAS_N" *) inout DDR_ras_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR RESET_N" *) inout DDR_reset_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR WE_N" *) inout DDR_we_n;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO DDR_VRN" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME FIXED_IO, CAN_DEBUG false" *) inout FIXED_IO_ddr_vrn;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO DDR_VRP" *) inout FIXED_IO_ddr_vrp;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO MIO" *) inout [53:0]FIXED_IO_mio;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO PS_CLK" *) inout FIXED_IO_ps_clk;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO PS_PORB" *) inout FIXED_IO_ps_porb;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO PS_SRSTB" *) inout FIXED_IO_ps_srstb;
  output [7:0]led;
  input [7:0]sw;

  wire [14:0]DDR_addr;
  wire [2:0]DDR_ba;
  wire DDR_cas_n;
  wire DDR_ck_n;
  wire DDR_ck_p;
  wire DDR_cke;
  wire DDR_cs_n;
  wire [3:0]DDR_dm;
  wire [31:0]DDR_dq;
  wire [3:0]DDR_dqs_n;
  wire [3:0]DDR_dqs_p;
  wire DDR_odt;
  wire DDR_ras_n;
  wire DDR_reset_n;
  wire DDR_we_n;
  wire FIXED_IO_ddr_vrn;
  wire FIXED_IO_ddr_vrp;
  wire [53:0]FIXED_IO_mio;
  wire FIXED_IO_ps_clk;
  wire FIXED_IO_ps_porb;
  wire FIXED_IO_ps_srstb;
  wire [14:0]axi_smc_M00_AXI_ARADDR;
  wire [1:0]axi_smc_M00_AXI_ARBURST;
  wire [3:0]axi_smc_M00_AXI_ARCACHE;
  wire [7:0]axi_smc_M00_AXI_ARLEN;
  wire [0:0]axi_smc_M00_AXI_ARLOCK;
  wire [2:0]axi_smc_M00_AXI_ARPROT;
  wire axi_smc_M00_AXI_ARREADY;
  wire [2:0]axi_smc_M00_AXI_ARSIZE;
  wire axi_smc_M00_AXI_ARVALID;
  wire [14:0]axi_smc_M00_AXI_AWADDR;
  wire [1:0]axi_smc_M00_AXI_AWBURST;
  wire [3:0]axi_smc_M00_AXI_AWCACHE;
  wire [7:0]axi_smc_M00_AXI_AWLEN;
  wire [0:0]axi_smc_M00_AXI_AWLOCK;
  wire [2:0]axi_smc_M00_AXI_AWPROT;
  wire axi_smc_M00_AXI_AWREADY;
  wire [2:0]axi_smc_M00_AXI_AWSIZE;
  wire axi_smc_M00_AXI_AWVALID;
  wire axi_smc_M00_AXI_BREADY;
  wire [1:0]axi_smc_M00_AXI_BRESP;
  wire axi_smc_M00_AXI_BVALID;
  wire [31:0]axi_smc_M00_AXI_RDATA;
  wire axi_smc_M00_AXI_RLAST;
  wire axi_smc_M00_AXI_RREADY;
  wire [1:0]axi_smc_M00_AXI_RRESP;
  wire axi_smc_M00_AXI_RVALID;
  wire [31:0]axi_smc_M00_AXI_WDATA;
  wire axi_smc_M00_AXI_WLAST;
  wire axi_smc_M00_AXI_WREADY;
  wire [3:0]axi_smc_M00_AXI_WSTRB;
  wire axi_smc_M00_AXI_WVALID;
  wire [14:0]axi_smc_M01_AXI_ARADDR;
  wire [1:0]axi_smc_M01_AXI_ARBURST;
  wire [3:0]axi_smc_M01_AXI_ARCACHE;
  wire [7:0]axi_smc_M01_AXI_ARLEN;
  wire [0:0]axi_smc_M01_AXI_ARLOCK;
  wire [2:0]axi_smc_M01_AXI_ARPROT;
  wire axi_smc_M01_AXI_ARREADY;
  wire [2:0]axi_smc_M01_AXI_ARSIZE;
  wire axi_smc_M01_AXI_ARVALID;
  wire [14:0]axi_smc_M01_AXI_AWADDR;
  wire [1:0]axi_smc_M01_AXI_AWBURST;
  wire [3:0]axi_smc_M01_AXI_AWCACHE;
  wire [7:0]axi_smc_M01_AXI_AWLEN;
  wire [0:0]axi_smc_M01_AXI_AWLOCK;
  wire [2:0]axi_smc_M01_AXI_AWPROT;
  wire axi_smc_M01_AXI_AWREADY;
  wire [2:0]axi_smc_M01_AXI_AWSIZE;
  wire axi_smc_M01_AXI_AWVALID;
  wire axi_smc_M01_AXI_BREADY;
  wire [1:0]axi_smc_M01_AXI_BRESP;
  wire axi_smc_M01_AXI_BVALID;
  wire [31:0]axi_smc_M01_AXI_RDATA;
  wire axi_smc_M01_AXI_RLAST;
  wire axi_smc_M01_AXI_RREADY;
  wire [1:0]axi_smc_M01_AXI_RRESP;
  wire axi_smc_M01_AXI_RVALID;
  wire [31:0]axi_smc_M01_AXI_WDATA;
  wire axi_smc_M01_AXI_WLAST;
  wire axi_smc_M01_AXI_WREADY;
  wire [3:0]axi_smc_M01_AXI_WSTRB;
  wire axi_smc_M01_AXI_WVALID;
  wire [7:0]led;
  wire processing_system7_0_FCLK_CLK0;
  wire processing_system7_0_FCLK_RESET0_N;
  wire [31:0]processing_system7_0_M_AXI_GP0_ARADDR;
  wire [1:0]processing_system7_0_M_AXI_GP0_ARBURST;
  wire [3:0]processing_system7_0_M_AXI_GP0_ARCACHE;
  wire [11:0]processing_system7_0_M_AXI_GP0_ARID;
  wire [3:0]processing_system7_0_M_AXI_GP0_ARLEN;
  wire [1:0]processing_system7_0_M_AXI_GP0_ARLOCK;
  wire [2:0]processing_system7_0_M_AXI_GP0_ARPROT;
  wire [3:0]processing_system7_0_M_AXI_GP0_ARQOS;
  wire processing_system7_0_M_AXI_GP0_ARREADY;
  wire [2:0]processing_system7_0_M_AXI_GP0_ARSIZE;
  wire processing_system7_0_M_AXI_GP0_ARVALID;
  wire [31:0]processing_system7_0_M_AXI_GP0_AWADDR;
  wire [1:0]processing_system7_0_M_AXI_GP0_AWBURST;
  wire [3:0]processing_system7_0_M_AXI_GP0_AWCACHE;
  wire [11:0]processing_system7_0_M_AXI_GP0_AWID;
  wire [3:0]processing_system7_0_M_AXI_GP0_AWLEN;
  wire [1:0]processing_system7_0_M_AXI_GP0_AWLOCK;
  wire [2:0]processing_system7_0_M_AXI_GP0_AWPROT;
  wire [3:0]processing_system7_0_M_AXI_GP0_AWQOS;
  wire processing_system7_0_M_AXI_GP0_AWREADY;
  wire [2:0]processing_system7_0_M_AXI_GP0_AWSIZE;
  wire processing_system7_0_M_AXI_GP0_AWVALID;
  wire [11:0]processing_system7_0_M_AXI_GP0_BID;
  wire processing_system7_0_M_AXI_GP0_BREADY;
  wire [1:0]processing_system7_0_M_AXI_GP0_BRESP;
  wire processing_system7_0_M_AXI_GP0_BVALID;
  wire [31:0]processing_system7_0_M_AXI_GP0_RDATA;
  wire [11:0]processing_system7_0_M_AXI_GP0_RID;
  wire processing_system7_0_M_AXI_GP0_RLAST;
  wire processing_system7_0_M_AXI_GP0_RREADY;
  wire [1:0]processing_system7_0_M_AXI_GP0_RRESP;
  wire processing_system7_0_M_AXI_GP0_RVALID;
  wire [31:0]processing_system7_0_M_AXI_GP0_WDATA;
  wire [11:0]processing_system7_0_M_AXI_GP0_WID;
  wire processing_system7_0_M_AXI_GP0_WLAST;
  wire processing_system7_0_M_AXI_GP0_WREADY;
  wire [3:0]processing_system7_0_M_AXI_GP0_WSTRB;
  wire processing_system7_0_M_AXI_GP0_WVALID;
  wire [0:0]rst_ps7_0_100M_peripheral_aresetn;
  wire [7:0]sw;

  design_1_axi_smc_0 axi_smc
       (.M00_AXI_araddr(axi_smc_M00_AXI_ARADDR),
        .M00_AXI_arburst(axi_smc_M00_AXI_ARBURST),
        .M00_AXI_arcache(axi_smc_M00_AXI_ARCACHE),
        .M00_AXI_arlen(axi_smc_M00_AXI_ARLEN),
        .M00_AXI_arlock(axi_smc_M00_AXI_ARLOCK),
        .M00_AXI_arprot(axi_smc_M00_AXI_ARPROT),
        .M00_AXI_arready(axi_smc_M00_AXI_ARREADY),
        .M00_AXI_arsize(axi_smc_M00_AXI_ARSIZE),
        .M00_AXI_arvalid(axi_smc_M00_AXI_ARVALID),
        .M00_AXI_awaddr(axi_smc_M00_AXI_AWADDR),
        .M00_AXI_awburst(axi_smc_M00_AXI_AWBURST),
        .M00_AXI_awcache(axi_smc_M00_AXI_AWCACHE),
        .M00_AXI_awlen(axi_smc_M00_AXI_AWLEN),
        .M00_AXI_awlock(axi_smc_M00_AXI_AWLOCK),
        .M00_AXI_awprot(axi_smc_M00_AXI_AWPROT),
        .M00_AXI_awready(axi_smc_M00_AXI_AWREADY),
        .M00_AXI_awsize(axi_smc_M00_AXI_AWSIZE),
        .M00_AXI_awvalid(axi_smc_M00_AXI_AWVALID),
        .M00_AXI_bready(axi_smc_M00_AXI_BREADY),
        .M00_AXI_bresp(axi_smc_M00_AXI_BRESP),
        .M00_AXI_bvalid(axi_smc_M00_AXI_BVALID),
        .M00_AXI_rdata(axi_smc_M00_AXI_RDATA),
        .M00_AXI_rlast(axi_smc_M00_AXI_RLAST),
        .M00_AXI_rready(axi_smc_M00_AXI_RREADY),
        .M00_AXI_rresp(axi_smc_M00_AXI_RRESP),
        .M00_AXI_rvalid(axi_smc_M00_AXI_RVALID),
        .M00_AXI_wdata(axi_smc_M00_AXI_WDATA),
        .M00_AXI_wlast(axi_smc_M00_AXI_WLAST),
        .M00_AXI_wready(axi_smc_M00_AXI_WREADY),
        .M00_AXI_wstrb(axi_smc_M00_AXI_WSTRB),
        .M00_AXI_wvalid(axi_smc_M00_AXI_WVALID),
        .M01_AXI_araddr(axi_smc_M01_AXI_ARADDR),
        .M01_AXI_arburst(axi_smc_M01_AXI_ARBURST),
        .M01_AXI_arcache(axi_smc_M01_AXI_ARCACHE),
        .M01_AXI_arlen(axi_smc_M01_AXI_ARLEN),
        .M01_AXI_arlock(axi_smc_M01_AXI_ARLOCK),
        .M01_AXI_arprot(axi_smc_M01_AXI_ARPROT),
        .M01_AXI_arready(axi_smc_M01_AXI_ARREADY),
        .M01_AXI_arsize(axi_smc_M01_AXI_ARSIZE),
        .M01_AXI_arvalid(axi_smc_M01_AXI_ARVALID),
        .M01_AXI_awaddr(axi_smc_M01_AXI_AWADDR),
        .M01_AXI_awburst(axi_smc_M01_AXI_AWBURST),
        .M01_AXI_awcache(axi_smc_M01_AXI_AWCACHE),
        .M01_AXI_awlen(axi_smc_M01_AXI_AWLEN),
        .M01_AXI_awlock(axi_smc_M01_AXI_AWLOCK),
        .M01_AXI_awprot(axi_smc_M01_AXI_AWPROT),
        .M01_AXI_awready(axi_smc_M01_AXI_AWREADY),
        .M01_AXI_awsize(axi_smc_M01_AXI_AWSIZE),
        .M01_AXI_awvalid(axi_smc_M01_AXI_AWVALID),
        .M01_AXI_bready(axi_smc_M01_AXI_BREADY),
        .M01_AXI_bresp(axi_smc_M01_AXI_BRESP),
        .M01_AXI_bvalid(axi_smc_M01_AXI_BVALID),
        .M01_AXI_rdata(axi_smc_M01_AXI_RDATA),
        .M01_AXI_rlast(axi_smc_M01_AXI_RLAST),
        .M01_AXI_rready(axi_smc_M01_AXI_RREADY),
        .M01_AXI_rresp(axi_smc_M01_AXI_RRESP),
        .M01_AXI_rvalid(axi_smc_M01_AXI_RVALID),
        .M01_AXI_wdata(axi_smc_M01_AXI_WDATA),
        .M01_AXI_wlast(axi_smc_M01_AXI_WLAST),
        .M01_AXI_wready(axi_smc_M01_AXI_WREADY),
        .M01_AXI_wstrb(axi_smc_M01_AXI_WSTRB),
        .M01_AXI_wvalid(axi_smc_M01_AXI_WVALID),
        .S00_AXI_araddr(processing_system7_0_M_AXI_GP0_ARADDR),
        .S00_AXI_arburst(processing_system7_0_M_AXI_GP0_ARBURST),
        .S00_AXI_arcache(processing_system7_0_M_AXI_GP0_ARCACHE),
        .S00_AXI_arid(processing_system7_0_M_AXI_GP0_ARID),
        .S00_AXI_arlen(processing_system7_0_M_AXI_GP0_ARLEN),
        .S00_AXI_arlock(processing_system7_0_M_AXI_GP0_ARLOCK),
        .S00_AXI_arprot(processing_system7_0_M_AXI_GP0_ARPROT),
        .S00_AXI_arqos(processing_system7_0_M_AXI_GP0_ARQOS),
        .S00_AXI_arready(processing_system7_0_M_AXI_GP0_ARREADY),
        .S00_AXI_arsize(processing_system7_0_M_AXI_GP0_ARSIZE),
        .S00_AXI_arvalid(processing_system7_0_M_AXI_GP0_ARVALID),
        .S00_AXI_awaddr(processing_system7_0_M_AXI_GP0_AWADDR),
        .S00_AXI_awburst(processing_system7_0_M_AXI_GP0_AWBURST),
        .S00_AXI_awcache(processing_system7_0_M_AXI_GP0_AWCACHE),
        .S00_AXI_awid(processing_system7_0_M_AXI_GP0_AWID),
        .S00_AXI_awlen(processing_system7_0_M_AXI_GP0_AWLEN),
        .S00_AXI_awlock(processing_system7_0_M_AXI_GP0_AWLOCK),
        .S00_AXI_awprot(processing_system7_0_M_AXI_GP0_AWPROT),
        .S00_AXI_awqos(processing_system7_0_M_AXI_GP0_AWQOS),
        .S00_AXI_awready(processing_system7_0_M_AXI_GP0_AWREADY),
        .S00_AXI_awsize(processing_system7_0_M_AXI_GP0_AWSIZE),
        .S00_AXI_awvalid(processing_system7_0_M_AXI_GP0_AWVALID),
        .S00_AXI_bid(processing_system7_0_M_AXI_GP0_BID),
        .S00_AXI_bready(processing_system7_0_M_AXI_GP0_BREADY),
        .S00_AXI_bresp(processing_system7_0_M_AXI_GP0_BRESP),
        .S00_AXI_bvalid(processing_system7_0_M_AXI_GP0_BVALID),
        .S00_AXI_rdata(processing_system7_0_M_AXI_GP0_RDATA),
        .S00_AXI_rid(processing_system7_0_M_AXI_GP0_RID),
        .S00_AXI_rlast(processing_system7_0_M_AXI_GP0_RLAST),
        .S00_AXI_rready(processing_system7_0_M_AXI_GP0_RREADY),
        .S00_AXI_rresp(processing_system7_0_M_AXI_GP0_RRESP),
        .S00_AXI_rvalid(processing_system7_0_M_AXI_GP0_RVALID),
        .S00_AXI_wdata(processing_system7_0_M_AXI_GP0_WDATA),
        .S00_AXI_wid(processing_system7_0_M_AXI_GP0_WID),
        .S00_AXI_wlast(processing_system7_0_M_AXI_GP0_WLAST),
        .S00_AXI_wready(processing_system7_0_M_AXI_GP0_WREADY),
        .S00_AXI_wstrb(processing_system7_0_M_AXI_GP0_WSTRB),
        .S00_AXI_wvalid(processing_system7_0_M_AXI_GP0_WVALID),
        .aclk(processing_system7_0_FCLK_CLK0),
        .aresetn(rst_ps7_0_100M_peripheral_aresetn));
  cartridge_imp_13YHPQD cartridge
       (.S_AXI_CHR_araddr(axi_smc_M01_AXI_ARADDR),
        .S_AXI_CHR_arburst(axi_smc_M01_AXI_ARBURST),
        .S_AXI_CHR_arcache(axi_smc_M01_AXI_ARCACHE),
        .S_AXI_CHR_arlen(axi_smc_M01_AXI_ARLEN),
        .S_AXI_CHR_arlock(axi_smc_M01_AXI_ARLOCK),
        .S_AXI_CHR_arprot(axi_smc_M01_AXI_ARPROT),
        .S_AXI_CHR_arready(axi_smc_M01_AXI_ARREADY),
        .S_AXI_CHR_arsize(axi_smc_M01_AXI_ARSIZE),
        .S_AXI_CHR_arvalid(axi_smc_M01_AXI_ARVALID),
        .S_AXI_CHR_awaddr(axi_smc_M01_AXI_AWADDR),
        .S_AXI_CHR_awburst(axi_smc_M01_AXI_AWBURST),
        .S_AXI_CHR_awcache(axi_smc_M01_AXI_AWCACHE),
        .S_AXI_CHR_awlen(axi_smc_M01_AXI_AWLEN),
        .S_AXI_CHR_awlock(axi_smc_M01_AXI_AWLOCK),
        .S_AXI_CHR_awprot(axi_smc_M01_AXI_AWPROT),
        .S_AXI_CHR_awready(axi_smc_M01_AXI_AWREADY),
        .S_AXI_CHR_awsize(axi_smc_M01_AXI_AWSIZE),
        .S_AXI_CHR_awvalid(axi_smc_M01_AXI_AWVALID),
        .S_AXI_CHR_bready(axi_smc_M01_AXI_BREADY),
        .S_AXI_CHR_bresp(axi_smc_M01_AXI_BRESP),
        .S_AXI_CHR_bvalid(axi_smc_M01_AXI_BVALID),
        .S_AXI_CHR_rdata(axi_smc_M01_AXI_RDATA),
        .S_AXI_CHR_rlast(axi_smc_M01_AXI_RLAST),
        .S_AXI_CHR_rready(axi_smc_M01_AXI_RREADY),
        .S_AXI_CHR_rresp(axi_smc_M01_AXI_RRESP),
        .S_AXI_CHR_rvalid(axi_smc_M01_AXI_RVALID),
        .S_AXI_CHR_wdata(axi_smc_M01_AXI_WDATA),
        .S_AXI_CHR_wlast(axi_smc_M01_AXI_WLAST),
        .S_AXI_CHR_wready(axi_smc_M01_AXI_WREADY),
        .S_AXI_CHR_wstrb(axi_smc_M01_AXI_WSTRB),
        .S_AXI_CHR_wvalid(axi_smc_M01_AXI_WVALID),
        .S_AXI_PRG_araddr(axi_smc_M00_AXI_ARADDR),
        .S_AXI_PRG_arburst(axi_smc_M00_AXI_ARBURST),
        .S_AXI_PRG_arcache(axi_smc_M00_AXI_ARCACHE),
        .S_AXI_PRG_arlen(axi_smc_M00_AXI_ARLEN),
        .S_AXI_PRG_arlock(axi_smc_M00_AXI_ARLOCK),
        .S_AXI_PRG_arprot(axi_smc_M00_AXI_ARPROT),
        .S_AXI_PRG_arready(axi_smc_M00_AXI_ARREADY),
        .S_AXI_PRG_arsize(axi_smc_M00_AXI_ARSIZE),
        .S_AXI_PRG_arvalid(axi_smc_M00_AXI_ARVALID),
        .S_AXI_PRG_awaddr(axi_smc_M00_AXI_AWADDR),
        .S_AXI_PRG_awburst(axi_smc_M00_AXI_AWBURST),
        .S_AXI_PRG_awcache(axi_smc_M00_AXI_AWCACHE),
        .S_AXI_PRG_awlen(axi_smc_M00_AXI_AWLEN),
        .S_AXI_PRG_awlock(axi_smc_M00_AXI_AWLOCK),
        .S_AXI_PRG_awprot(axi_smc_M00_AXI_AWPROT),
        .S_AXI_PRG_awready(axi_smc_M00_AXI_AWREADY),
        .S_AXI_PRG_awsize(axi_smc_M00_AXI_AWSIZE),
        .S_AXI_PRG_awvalid(axi_smc_M00_AXI_AWVALID),
        .S_AXI_PRG_bready(axi_smc_M00_AXI_BREADY),
        .S_AXI_PRG_bresp(axi_smc_M00_AXI_BRESP),
        .S_AXI_PRG_bvalid(axi_smc_M00_AXI_BVALID),
        .S_AXI_PRG_rdata(axi_smc_M00_AXI_RDATA),
        .S_AXI_PRG_rlast(axi_smc_M00_AXI_RLAST),
        .S_AXI_PRG_rready(axi_smc_M00_AXI_RREADY),
        .S_AXI_PRG_rresp(axi_smc_M00_AXI_RRESP),
        .S_AXI_PRG_rvalid(axi_smc_M00_AXI_RVALID),
        .S_AXI_PRG_wdata(axi_smc_M00_AXI_WDATA),
        .S_AXI_PRG_wlast(axi_smc_M00_AXI_WLAST),
        .S_AXI_PRG_wready(axi_smc_M00_AXI_WREADY),
        .S_AXI_PRG_wstrb(axi_smc_M00_AXI_WSTRB),
        .S_AXI_PRG_wvalid(axi_smc_M00_AXI_WVALID),
        .led(led),
        .s_axi_aclk(processing_system7_0_FCLK_CLK0),
        .s_axi_aresetn(rst_ps7_0_100M_peripheral_aresetn),
        .s_mapper_cpu_addr_0(sw));
  (* BMM_INFO_PROCESSOR = "arm > design_1 cartridge/axi_bram_ctrl_prg design_1 cartridge/axi_bram_ctrl_chr" *) 
  (* KEEP_HIERARCHY = "YES" *) 
  design_1_processing_system7_0_0 processing_system7_0
       (.DDR_Addr(DDR_addr),
        .DDR_BankAddr(DDR_ba),
        .DDR_CAS_n(DDR_cas_n),
        .DDR_CKE(DDR_cke),
        .DDR_CS_n(DDR_cs_n),
        .DDR_Clk(DDR_ck_p),
        .DDR_Clk_n(DDR_ck_n),
        .DDR_DM(DDR_dm),
        .DDR_DQ(DDR_dq),
        .DDR_DQS(DDR_dqs_p),
        .DDR_DQS_n(DDR_dqs_n),
        .DDR_DRSTB(DDR_reset_n),
        .DDR_ODT(DDR_odt),
        .DDR_RAS_n(DDR_ras_n),
        .DDR_VRN(FIXED_IO_ddr_vrn),
        .DDR_VRP(FIXED_IO_ddr_vrp),
        .DDR_WEB(DDR_we_n),
        .ENET0_MDIO_I(1'b0),
        .FCLK_CLK0(processing_system7_0_FCLK_CLK0),
        .FCLK_RESET0_N(processing_system7_0_FCLK_RESET0_N),
        .MIO(FIXED_IO_mio),
        .M_AXI_GP0_ACLK(processing_system7_0_FCLK_CLK0),
        .M_AXI_GP0_ARADDR(processing_system7_0_M_AXI_GP0_ARADDR),
        .M_AXI_GP0_ARBURST(processing_system7_0_M_AXI_GP0_ARBURST),
        .M_AXI_GP0_ARCACHE(processing_system7_0_M_AXI_GP0_ARCACHE),
        .M_AXI_GP0_ARID(processing_system7_0_M_AXI_GP0_ARID),
        .M_AXI_GP0_ARLEN(processing_system7_0_M_AXI_GP0_ARLEN),
        .M_AXI_GP0_ARLOCK(processing_system7_0_M_AXI_GP0_ARLOCK),
        .M_AXI_GP0_ARPROT(processing_system7_0_M_AXI_GP0_ARPROT),
        .M_AXI_GP0_ARQOS(processing_system7_0_M_AXI_GP0_ARQOS),
        .M_AXI_GP0_ARREADY(processing_system7_0_M_AXI_GP0_ARREADY),
        .M_AXI_GP0_ARSIZE(processing_system7_0_M_AXI_GP0_ARSIZE),
        .M_AXI_GP0_ARVALID(processing_system7_0_M_AXI_GP0_ARVALID),
        .M_AXI_GP0_AWADDR(processing_system7_0_M_AXI_GP0_AWADDR),
        .M_AXI_GP0_AWBURST(processing_system7_0_M_AXI_GP0_AWBURST),
        .M_AXI_GP0_AWCACHE(processing_system7_0_M_AXI_GP0_AWCACHE),
        .M_AXI_GP0_AWID(processing_system7_0_M_AXI_GP0_AWID),
        .M_AXI_GP0_AWLEN(processing_system7_0_M_AXI_GP0_AWLEN),
        .M_AXI_GP0_AWLOCK(processing_system7_0_M_AXI_GP0_AWLOCK),
        .M_AXI_GP0_AWPROT(processing_system7_0_M_AXI_GP0_AWPROT),
        .M_AXI_GP0_AWQOS(processing_system7_0_M_AXI_GP0_AWQOS),
        .M_AXI_GP0_AWREADY(processing_system7_0_M_AXI_GP0_AWREADY),
        .M_AXI_GP0_AWSIZE(processing_system7_0_M_AXI_GP0_AWSIZE),
        .M_AXI_GP0_AWVALID(processing_system7_0_M_AXI_GP0_AWVALID),
        .M_AXI_GP0_BID(processing_system7_0_M_AXI_GP0_BID),
        .M_AXI_GP0_BREADY(processing_system7_0_M_AXI_GP0_BREADY),
        .M_AXI_GP0_BRESP(processing_system7_0_M_AXI_GP0_BRESP),
        .M_AXI_GP0_BVALID(processing_system7_0_M_AXI_GP0_BVALID),
        .M_AXI_GP0_RDATA(processing_system7_0_M_AXI_GP0_RDATA),
        .M_AXI_GP0_RID(processing_system7_0_M_AXI_GP0_RID),
        .M_AXI_GP0_RLAST(processing_system7_0_M_AXI_GP0_RLAST),
        .M_AXI_GP0_RREADY(processing_system7_0_M_AXI_GP0_RREADY),
        .M_AXI_GP0_RRESP(processing_system7_0_M_AXI_GP0_RRESP),
        .M_AXI_GP0_RVALID(processing_system7_0_M_AXI_GP0_RVALID),
        .M_AXI_GP0_WDATA(processing_system7_0_M_AXI_GP0_WDATA),
        .M_AXI_GP0_WID(processing_system7_0_M_AXI_GP0_WID),
        .M_AXI_GP0_WLAST(processing_system7_0_M_AXI_GP0_WLAST),
        .M_AXI_GP0_WREADY(processing_system7_0_M_AXI_GP0_WREADY),
        .M_AXI_GP0_WSTRB(processing_system7_0_M_AXI_GP0_WSTRB),
        .M_AXI_GP0_WVALID(processing_system7_0_M_AXI_GP0_WVALID),
        .PS_CLK(FIXED_IO_ps_clk),
        .PS_PORB(FIXED_IO_ps_porb),
        .PS_SRSTB(FIXED_IO_ps_srstb),
        .SDIO0_WP(1'b0),
        .USB0_VBUS_PWRFAULT(1'b0));
  design_1_rst_ps7_0_100M_0 rst_ps7_0_100M
       (.aux_reset_in(1'b1),
        .dcm_locked(1'b1),
        .ext_reset_in(processing_system7_0_FCLK_RESET0_N),
        .mb_debug_sys_rst(1'b0),
        .peripheral_aresetn(rst_ps7_0_100M_peripheral_aresetn),
        .slowest_sync_clk(processing_system7_0_FCLK_CLK0));
endmodule
