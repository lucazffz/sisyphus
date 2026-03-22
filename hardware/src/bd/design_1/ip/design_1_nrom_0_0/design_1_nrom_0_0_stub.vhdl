-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
-- Date        : Sun Mar 22 17:25:43 2026
-- Host        : lucazs-desktop running 64-bit unknown
-- Command     : write_vhdl -force -mode synth_stub
--               /home/lucaz/Projects/sisyphus/hardware/src/bd/design_1/ip/design_1_nrom_0_0/design_1_nrom_0_0_stub.vhdl
-- Design      : design_1_nrom_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg484-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity design_1_nrom_0_0 is
  Port ( 
    s_mapper_ciram_a10 : out STD_LOGIC;
    s_mapper_ppu_rd_n : in STD_LOGIC;
    s_mapper_irq_n : out STD_LOGIC;
    s_mapper_cpu_addr : in STD_LOGIC_VECTOR ( 13 downto 0 );
    s_mapper_ppu_addr : in STD_LOGIC_VECTOR ( 12 downto 0 );
    s_mapper_ppu_a13_n : in STD_LOGIC;
    s_mapper_ciram_ce_n : out STD_LOGIC;
    s_mapper_romsel_n : in STD_LOGIC;
    s_mapper_cpu_d_tx_en : out STD_LOGIC;
    s_mapper_ppu_d_tx_en : out STD_LOGIC;
    prg_addr : out STD_LOGIC_VECTOR ( 13 downto 0 );
    prg_we : out STD_LOGIC;
    prg_en : out STD_LOGIC;
    chr_addr : out STD_LOGIC_VECTOR ( 12 downto 0 );
    chr_we : out STD_LOGIC;
    chr_en : out STD_LOGIC
  );

  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_nrom_0_0 : entity is "design_1_nrom_0_0,nrom,{}";
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of design_1_nrom_0_0 : entity is "design_1_nrom_0_0,nrom,{x_ipProduct=Vivado 2025.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=nrom,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_nrom_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of design_1_nrom_0_0 : entity is "module_ref";
end design_1_nrom_0_0;

architecture stub of design_1_nrom_0_0 is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "s_mapper_ciram_a10,s_mapper_ppu_rd_n,s_mapper_irq_n,s_mapper_cpu_addr[13:0],s_mapper_ppu_addr[12:0],s_mapper_ppu_a13_n,s_mapper_ciram_ce_n,s_mapper_romsel_n,s_mapper_cpu_d_tx_en,s_mapper_ppu_d_tx_en,prg_addr[13:0],prg_we,prg_en,chr_addr[12:0],chr_we,chr_en";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of s_mapper_ciram_a10 : signal is "user:user:mapper:1.1 s_mapper CIRAM_A10";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of s_mapper_ciram_a10 : signal is "slave";
  attribute X_INTERFACE_INFO of s_mapper_ppu_rd_n : signal is "user:user:mapper:1.1 s_mapper PPU_RD_N";
  attribute X_INTERFACE_INFO of s_mapper_irq_n : signal is "user:user:mapper:1.1 s_mapper IRQ_N";
  attribute X_INTERFACE_INFO of s_mapper_cpu_addr : signal is "user:user:mapper:1.1 s_mapper CPU_ADDR";
  attribute X_INTERFACE_INFO of s_mapper_ppu_addr : signal is "user:user:mapper:1.1 s_mapper PPU_ADDR";
  attribute X_INTERFACE_INFO of s_mapper_ppu_a13_n : signal is "user:user:mapper:1.1 s_mapper PPU_A13_N";
  attribute X_INTERFACE_INFO of s_mapper_ciram_ce_n : signal is "user:user:mapper:1.1 s_mapper CIRAM_CE_N";
  attribute X_INTERFACE_INFO of s_mapper_romsel_n : signal is "user:user:mapper:1.1 s_mapper ROMSEL_N";
  attribute X_INTERFACE_INFO of s_mapper_cpu_d_tx_en : signal is "user:user:mapper:1.1 s_mapper CPU_D_TX_EN";
  attribute X_INTERFACE_INFO of s_mapper_ppu_d_tx_en : signal is "user:user:mapper:1.1 s_mapper PPU_D_TX_EN";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of stub : architecture is "nrom,Vivado 2025.2";
begin
end;
