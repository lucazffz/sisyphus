-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
-- Date        : Sat Mar 28 21:26:09 2026
-- Host        : lucazs-desktop running 64-bit unknown
-- Command     : write_vhdl -force -mode synth_stub
--               /home/lucaz/Projects/sisyphus/hardware/src/bd/design_1/ip/design_1_mapper_wrapper_0_1/design_1_mapper_wrapper_0_1_stub.vhdl
-- Design      : design_1_mapper_wrapper_0_1
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg484-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity design_1_mapper_wrapper_0_1 is
  Port ( 
    cartridge_ppu_d : inout STD_LOGIC_VECTOR ( 7 downto 0 );
    cartridge_ppu_a : in STD_LOGIC_VECTOR ( 13 downto 0 );
    cartridge_ppu_a13_n : in STD_LOGIC;
    cartridge_ppu_wr_n : in STD_LOGIC;
    cartridge_ppu_rd_n : in STD_LOGIC;
    cartridge_cpu_d : inout STD_LOGIC_VECTOR ( 7 downto 0 );
    cartridge_cpu_a : in STD_LOGIC_VECTOR ( 14 downto 0 );
    cartridge_cpu_rw : in STD_LOGIC;
    cartridge_m2 : in STD_LOGIC;
    cartridge_system_clk : in STD_LOGIC;
    cartridge_romsel_n : in STD_LOGIC;
    cartridge_irq_n : out STD_LOGIC;
    cartridge_ciram_ce_n : out STD_LOGIC;
    cartridge_ciram_a10 : out STD_LOGIC;
    bram_prg_addr : out STD_LOGIC_VECTOR ( 12 downto 0 );
    bram_prg_din : out STD_LOGIC_VECTOR ( 31 downto 0 );
    bram_prg_dout : in STD_LOGIC_VECTOR ( 31 downto 0 );
    bram_prg_clk : out STD_LOGIC;
    bram_prg_en : out STD_LOGIC;
    bram_prg_rst : out STD_LOGIC;
    bram_prg_we : out STD_LOGIC_VECTOR ( 3 downto 0 );
    bram_chr_addr : out STD_LOGIC_VECTOR ( 12 downto 0 );
    bram_chr_din : out STD_LOGIC_VECTOR ( 31 downto 0 );
    bram_chr_dout : in STD_LOGIC_VECTOR ( 31 downto 0 );
    bram_chr_clk : out STD_LOGIC;
    bram_chr_en : out STD_LOGIC;
    bram_chr_rst : out STD_LOGIC;
    bram_chr_we : out STD_LOGIC_VECTOR ( 3 downto 0 );
    temp_cpu_data : out STD_LOGIC_VECTOR ( 7 downto 0 );
    temp_ppu_data : out STD_LOGIC_VECTOR ( 7 downto 0 );
    clk : in STD_LOGIC;
    cpu_data_dir : out STD_LOGIC;
    ppu_data_dir : out STD_LOGIC
  );

  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_mapper_wrapper_0_1 : entity is "design_1_mapper_wrapper_0_1,mapper_wrapper,{}";
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of design_1_mapper_wrapper_0_1 : entity is "design_1_mapper_wrapper_0_1,mapper_wrapper,{x_ipProduct=Vivado 2025.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=mapper_wrapper,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED,MEM_DEPTH=8192}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_mapper_wrapper_0_1 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of design_1_mapper_wrapper_0_1 : entity is "module_ref";
end design_1_mapper_wrapper_0_1;

architecture stub of design_1_mapper_wrapper_0_1 is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "cartridge_ppu_d[7:0],cartridge_ppu_a[13:0],cartridge_ppu_a13_n,cartridge_ppu_wr_n,cartridge_ppu_rd_n,cartridge_cpu_d[7:0],cartridge_cpu_a[14:0],cartridge_cpu_rw,cartridge_m2,cartridge_system_clk,cartridge_romsel_n,cartridge_irq_n,cartridge_ciram_ce_n,cartridge_ciram_a10,bram_prg_addr[12:0],bram_prg_din[31:0],bram_prg_dout[31:0],bram_prg_clk,bram_prg_en,bram_prg_rst,bram_prg_we[3:0],bram_chr_addr[12:0],bram_chr_din[31:0],bram_chr_dout[31:0],bram_chr_clk,bram_chr_en,bram_chr_rst,bram_chr_we[3:0],temp_cpu_data[7:0],temp_ppu_data[7:0],clk,cpu_data_dir,ppu_data_dir";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of cartridge_ppu_d : signal is "user:user:cartridge:1.1 CARTRIDGE PPU_DATA";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of cartridge_ppu_d : signal is "slave";
  attribute X_INTERFACE_INFO of cartridge_ppu_a : signal is "user:user:cartridge:1.1 CARTRIDGE PPU_ADDR";
  attribute X_INTERFACE_INFO of cartridge_ppu_a13_n : signal is "user:user:cartridge:1.1 CARTRIDGE PPU_A13_N";
  attribute X_INTERFACE_INFO of cartridge_ppu_wr_n : signal is "user:user:cartridge:1.1 CARTRIDGE PPU_WR_N";
  attribute X_INTERFACE_INFO of cartridge_ppu_rd_n : signal is "user:user:cartridge:1.1 CARTRIDGE PPU_RD_N";
  attribute X_INTERFACE_INFO of cartridge_cpu_d : signal is "user:user:cartridge:1.1 CARTRIDGE CPU_DATA";
  attribute X_INTERFACE_INFO of cartridge_cpu_a : signal is "user:user:cartridge:1.1 CARTRIDGE CPU_ADDR";
  attribute X_INTERFACE_INFO of cartridge_cpu_rw : signal is "user:user:cartridge:1.1 CARTRIDGE CPU_RW";
  attribute X_INTERFACE_INFO of cartridge_m2 : signal is "user:user:cartridge:1.1 CARTRIDGE M2";
  attribute X_INTERFACE_INFO of cartridge_system_clk : signal is "user:user:cartridge:1.1 CARTRIDGE SYSTEM_CLK";
  attribute X_INTERFACE_INFO of cartridge_romsel_n : signal is "user:user:cartridge:1.1 CARTRIDGE ROMSEL_N";
  attribute X_INTERFACE_INFO of cartridge_irq_n : signal is "user:user:cartridge:1.1 CARTRIDGE IRQ_N";
  attribute X_INTERFACE_INFO of cartridge_ciram_ce_n : signal is "user:user:cartridge:1.1 CARTRIDGE CIRAM_CE_N";
  attribute X_INTERFACE_INFO of cartridge_ciram_a10 : signal is "user:user:cartridge:1.1 CARTRIDGE CIRAM_A10";
  attribute X_INTERFACE_INFO of bram_prg_addr : signal is "xilinx.com:interface:bram:1.0 BRAM_PRG ADDR";
  attribute X_INTERFACE_MODE of bram_prg_addr : signal is "master";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of bram_prg_addr : signal is "XIL_INTERFACENAME BRAM_PRG, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1";
  attribute X_INTERFACE_INFO of bram_prg_din : signal is "xilinx.com:interface:bram:1.0 BRAM_PRG DIN";
  attribute X_INTERFACE_INFO of bram_prg_dout : signal is "xilinx.com:interface:bram:1.0 BRAM_PRG DOUT";
  attribute X_INTERFACE_INFO of bram_prg_clk : signal is "xilinx.com:interface:bram:1.0 BRAM_PRG CLK";
  attribute X_INTERFACE_INFO of bram_prg_en : signal is "xilinx.com:interface:bram:1.0 BRAM_PRG EN";
  attribute X_INTERFACE_INFO of bram_prg_rst : signal is "xilinx.com:interface:bram:1.0 BRAM_PRG RST";
  attribute X_INTERFACE_INFO of bram_prg_we : signal is "xilinx.com:interface:bram:1.0 BRAM_PRG WE";
  attribute X_INTERFACE_INFO of bram_chr_addr : signal is "xilinx.com:interface:bram:1.0 BRAM_CHR ADDR";
  attribute X_INTERFACE_MODE of bram_chr_addr : signal is "master";
  attribute X_INTERFACE_PARAMETER of bram_chr_addr : signal is "XIL_INTERFACENAME BRAM_CHR, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1";
  attribute X_INTERFACE_INFO of bram_chr_din : signal is "xilinx.com:interface:bram:1.0 BRAM_CHR DIN";
  attribute X_INTERFACE_INFO of bram_chr_dout : signal is "xilinx.com:interface:bram:1.0 BRAM_CHR DOUT";
  attribute X_INTERFACE_INFO of bram_chr_clk : signal is "xilinx.com:interface:bram:1.0 BRAM_CHR CLK";
  attribute X_INTERFACE_INFO of bram_chr_en : signal is "xilinx.com:interface:bram:1.0 BRAM_CHR EN";
  attribute X_INTERFACE_INFO of bram_chr_rst : signal is "xilinx.com:interface:bram:1.0 BRAM_CHR RST";
  attribute X_INTERFACE_INFO of bram_chr_we : signal is "xilinx.com:interface:bram:1.0 BRAM_CHR WE";
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_MODE of clk : signal is "slave";
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, FREQ_HZ 1e+08, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of stub : architecture is "mapper_wrapper,Vivado 2025.2";
begin
end;
