-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
-- Date        : Sun Mar 22 17:25:43 2026
-- Host        : lucazs-desktop running 64-bit unknown
-- Command     : write_vhdl -force -mode funcsim
--               /home/lucaz/Projects/sisyphus/hardware/src/bd/design_1/ip/design_1_nrom_0_0/design_1_nrom_0_0_sim_netlist.vhdl
-- Design      : design_1_nrom_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg484-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_nrom_0_0 is
  port (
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
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_nrom_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_nrom_0_0 : entity is "design_1_nrom_0_0,nrom,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_nrom_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of design_1_nrom_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of design_1_nrom_0_0 : entity is "nrom,Vivado 2025.2";
end design_1_nrom_0_0;

architecture STRUCTURE of design_1_nrom_0_0 is
  signal \<const0>\ : STD_LOGIC;
  signal \<const1>\ : STD_LOGIC;
  signal \^prg_en\ : STD_LOGIC;
  signal \^s_mapper_cpu_addr\ : STD_LOGIC_VECTOR ( 13 downto 0 );
  signal \^s_mapper_ppu_a13_n\ : STD_LOGIC;
  signal \^s_mapper_ppu_addr\ : STD_LOGIC_VECTOR ( 12 downto 0 );
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of s_mapper_ciram_a10 : signal is "user:user:mapper:1.1 s_mapper CIRAM_A10";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of s_mapper_ciram_a10 : signal is "slave";
  attribute X_INTERFACE_INFO of s_mapper_ciram_ce_n : signal is "user:user:mapper:1.1 s_mapper CIRAM_CE_N";
  attribute X_INTERFACE_INFO of s_mapper_cpu_d_tx_en : signal is "user:user:mapper:1.1 s_mapper CPU_D_TX_EN";
  attribute X_INTERFACE_INFO of s_mapper_irq_n : signal is "user:user:mapper:1.1 s_mapper IRQ_N";
  attribute X_INTERFACE_INFO of s_mapper_ppu_a13_n : signal is "user:user:mapper:1.1 s_mapper PPU_A13_N";
  attribute X_INTERFACE_INFO of s_mapper_ppu_d_tx_en : signal is "user:user:mapper:1.1 s_mapper PPU_D_TX_EN";
  attribute X_INTERFACE_INFO of s_mapper_ppu_rd_n : signal is "user:user:mapper:1.1 s_mapper PPU_RD_N";
  attribute X_INTERFACE_INFO of s_mapper_romsel_n : signal is "user:user:mapper:1.1 s_mapper ROMSEL_N";
  attribute X_INTERFACE_INFO of s_mapper_cpu_addr : signal is "user:user:mapper:1.1 s_mapper CPU_ADDR";
  attribute X_INTERFACE_INFO of s_mapper_ppu_addr : signal is "user:user:mapper:1.1 s_mapper PPU_ADDR";
begin
  \^s_mapper_cpu_addr\(13 downto 0) <= s_mapper_cpu_addr(13 downto 0);
  \^s_mapper_ppu_a13_n\ <= s_mapper_ppu_a13_n;
  \^s_mapper_ppu_addr\(12 downto 0) <= s_mapper_ppu_addr(12 downto 0);
  chr_addr(12 downto 0) <= \^s_mapper_ppu_addr\(12 downto 0);
  chr_en <= \^s_mapper_ppu_a13_n\;
  chr_we <= \<const0>\;
  prg_addr(13 downto 0) <= \^s_mapper_cpu_addr\(13 downto 0);
  prg_en <= \^prg_en\;
  prg_we <= \<const0>\;
  s_mapper_ciram_a10 <= \^s_mapper_ppu_addr\(10);
  s_mapper_ciram_ce_n <= \^s_mapper_ppu_a13_n\;
  s_mapper_cpu_d_tx_en <= \^prg_en\;
  s_mapper_irq_n <= \<const1>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
VCC: unisim.vcomponents.VCC
     port map (
      P => \<const1>\
    );
prg_en_INST_0: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => s_mapper_romsel_n,
      O => \^prg_en\
    );
s_mapper_ppu_d_tx_en_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^s_mapper_ppu_a13_n\,
      I1 => s_mapper_ppu_rd_n,
      O => s_mapper_ppu_d_tx_en
    );
end STRUCTURE;
