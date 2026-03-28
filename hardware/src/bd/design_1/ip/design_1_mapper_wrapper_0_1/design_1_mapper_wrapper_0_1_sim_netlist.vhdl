-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
-- Date        : Sat Mar 28 21:26:09 2026
-- Host        : lucazs-desktop running 64-bit unknown
-- Command     : write_vhdl -force -mode funcsim
--               /home/lucaz/Projects/sisyphus/hardware/src/bd/design_1/ip/design_1_mapper_wrapper_0_1/design_1_mapper_wrapper_0_1_sim_netlist.vhdl
-- Design      : design_1_mapper_wrapper_0_1
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg484-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_mapper_wrapper_0_1_mapper_wrapper is
  port (
    temp_cpu_data : out STD_LOGIC_VECTOR ( 7 downto 0 );
    temp_ppu_data : out STD_LOGIC_VECTOR ( 7 downto 0 );
    bram_prg_din : out STD_LOGIC_VECTOR ( 31 downto 0 );
    bram_chr_din : out STD_LOGIC_VECTOR ( 31 downto 0 );
    cartridge_cpu_d : inout STD_LOGIC_VECTOR ( 7 downto 0 );
    cartridge_ppu_d : inout STD_LOGIC_VECTOR ( 7 downto 0 );
    cartridge_cpu_rw : in STD_LOGIC;
    cartridge_romsel_n : in STD_LOGIC;
    cartridge_ppu_a13_n : in STD_LOGIC;
    cartridge_ppu_rd_n : in STD_LOGIC;
    cartridge_cpu_a : in STD_LOGIC_VECTOR ( 1 downto 0 );
    bram_prg_dout : in STD_LOGIC_VECTOR ( 31 downto 0 );
    cartridge_ppu_a : in STD_LOGIC_VECTOR ( 1 downto 0 );
    bram_chr_dout : in STD_LOGIC_VECTOR ( 31 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_mapper_wrapper_0_1_mapper_wrapper : entity is "mapper_wrapper";
end design_1_mapper_wrapper_0_1_mapper_wrapper;

architecture STRUCTURE of design_1_mapper_wrapper_0_1_mapper_wrapper is
  signal chr_target_byte : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal prg_target_byte : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \cartridge_cpu_d[0]_INST_0\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \cartridge_cpu_d[1]_INST_0\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \cartridge_cpu_d[2]_INST_0\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \cartridge_cpu_d[3]_INST_0\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \cartridge_cpu_d[4]_INST_0\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \cartridge_cpu_d[5]_INST_0\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \cartridge_cpu_d[6]_INST_0\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \cartridge_cpu_d[7]_INST_0\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \cartridge_ppu_d[0]_INST_0\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \cartridge_ppu_d[1]_INST_0\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \cartridge_ppu_d[2]_INST_0\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \cartridge_ppu_d[3]_INST_0\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \cartridge_ppu_d[4]_INST_0\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \cartridge_ppu_d[5]_INST_0\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \cartridge_ppu_d[6]_INST_0\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \cartridge_ppu_d[7]_INST_0\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \temp_cpu_data[0]_INST_0\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \temp_cpu_data[1]_INST_0\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \temp_cpu_data[2]_INST_0\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \temp_cpu_data[3]_INST_0\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \temp_cpu_data[4]_INST_0\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \temp_cpu_data[5]_INST_0\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \temp_cpu_data[6]_INST_0\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \temp_cpu_data[7]_INST_0\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \temp_ppu_data[0]_INST_0\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \temp_ppu_data[1]_INST_0\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \temp_ppu_data[2]_INST_0\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \temp_ppu_data[3]_INST_0\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \temp_ppu_data[4]_INST_0\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \temp_ppu_data[5]_INST_0\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \temp_ppu_data[6]_INST_0\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \temp_ppu_data[7]_INST_0\ : label is "soft_lutpair8";
begin
\bram_chr_din[0]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"04000404"
    )
        port map (
      I0 => cartridge_ppu_a(1),
      I1 => cartridge_ppu_d(0),
      I2 => cartridge_ppu_a(0),
      I3 => cartridge_ppu_rd_n,
      I4 => cartridge_ppu_a13_n,
      O => bram_chr_din(0)
    );
\bram_chr_din[10]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40004040"
    )
        port map (
      I0 => cartridge_ppu_a(1),
      I1 => cartridge_ppu_a(0),
      I2 => cartridge_ppu_d(2),
      I3 => cartridge_ppu_rd_n,
      I4 => cartridge_ppu_a13_n,
      O => bram_chr_din(10)
    );
\bram_chr_din[11]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40004040"
    )
        port map (
      I0 => cartridge_ppu_a(1),
      I1 => cartridge_ppu_a(0),
      I2 => cartridge_ppu_d(3),
      I3 => cartridge_ppu_rd_n,
      I4 => cartridge_ppu_a13_n,
      O => bram_chr_din(11)
    );
\bram_chr_din[12]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40004040"
    )
        port map (
      I0 => cartridge_ppu_a(1),
      I1 => cartridge_ppu_a(0),
      I2 => cartridge_ppu_d(4),
      I3 => cartridge_ppu_rd_n,
      I4 => cartridge_ppu_a13_n,
      O => bram_chr_din(12)
    );
\bram_chr_din[13]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40004040"
    )
        port map (
      I0 => cartridge_ppu_a(1),
      I1 => cartridge_ppu_a(0),
      I2 => cartridge_ppu_d(5),
      I3 => cartridge_ppu_rd_n,
      I4 => cartridge_ppu_a13_n,
      O => bram_chr_din(13)
    );
\bram_chr_din[14]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40004040"
    )
        port map (
      I0 => cartridge_ppu_a(1),
      I1 => cartridge_ppu_a(0),
      I2 => cartridge_ppu_d(6),
      I3 => cartridge_ppu_rd_n,
      I4 => cartridge_ppu_a13_n,
      O => bram_chr_din(14)
    );
\bram_chr_din[15]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40004040"
    )
        port map (
      I0 => cartridge_ppu_a(1),
      I1 => cartridge_ppu_a(0),
      I2 => cartridge_ppu_d(7),
      I3 => cartridge_ppu_rd_n,
      I4 => cartridge_ppu_a13_n,
      O => bram_chr_din(15)
    );
\bram_chr_din[16]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20002020"
    )
        port map (
      I0 => cartridge_ppu_d(0),
      I1 => cartridge_ppu_a(0),
      I2 => cartridge_ppu_a(1),
      I3 => cartridge_ppu_rd_n,
      I4 => cartridge_ppu_a13_n,
      O => bram_chr_din(16)
    );
\bram_chr_din[17]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20002020"
    )
        port map (
      I0 => cartridge_ppu_d(1),
      I1 => cartridge_ppu_a(0),
      I2 => cartridge_ppu_a(1),
      I3 => cartridge_ppu_rd_n,
      I4 => cartridge_ppu_a13_n,
      O => bram_chr_din(17)
    );
\bram_chr_din[18]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20002020"
    )
        port map (
      I0 => cartridge_ppu_d(2),
      I1 => cartridge_ppu_a(0),
      I2 => cartridge_ppu_a(1),
      I3 => cartridge_ppu_rd_n,
      I4 => cartridge_ppu_a13_n,
      O => bram_chr_din(18)
    );
\bram_chr_din[19]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20002020"
    )
        port map (
      I0 => cartridge_ppu_d(3),
      I1 => cartridge_ppu_a(0),
      I2 => cartridge_ppu_a(1),
      I3 => cartridge_ppu_rd_n,
      I4 => cartridge_ppu_a13_n,
      O => bram_chr_din(19)
    );
\bram_chr_din[1]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"04000404"
    )
        port map (
      I0 => cartridge_ppu_a(1),
      I1 => cartridge_ppu_d(1),
      I2 => cartridge_ppu_a(0),
      I3 => cartridge_ppu_rd_n,
      I4 => cartridge_ppu_a13_n,
      O => bram_chr_din(1)
    );
\bram_chr_din[20]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20002020"
    )
        port map (
      I0 => cartridge_ppu_d(4),
      I1 => cartridge_ppu_a(0),
      I2 => cartridge_ppu_a(1),
      I3 => cartridge_ppu_rd_n,
      I4 => cartridge_ppu_a13_n,
      O => bram_chr_din(20)
    );
\bram_chr_din[21]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20002020"
    )
        port map (
      I0 => cartridge_ppu_d(5),
      I1 => cartridge_ppu_a(0),
      I2 => cartridge_ppu_a(1),
      I3 => cartridge_ppu_rd_n,
      I4 => cartridge_ppu_a13_n,
      O => bram_chr_din(21)
    );
\bram_chr_din[22]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20002020"
    )
        port map (
      I0 => cartridge_ppu_d(6),
      I1 => cartridge_ppu_a(0),
      I2 => cartridge_ppu_a(1),
      I3 => cartridge_ppu_rd_n,
      I4 => cartridge_ppu_a13_n,
      O => bram_chr_din(22)
    );
\bram_chr_din[23]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20002020"
    )
        port map (
      I0 => cartridge_ppu_d(7),
      I1 => cartridge_ppu_a(0),
      I2 => cartridge_ppu_a(1),
      I3 => cartridge_ppu_rd_n,
      I4 => cartridge_ppu_a13_n,
      O => bram_chr_din(23)
    );
\bram_chr_din[24]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80008080"
    )
        port map (
      I0 => cartridge_ppu_a(0),
      I1 => cartridge_ppu_d(0),
      I2 => cartridge_ppu_a(1),
      I3 => cartridge_ppu_rd_n,
      I4 => cartridge_ppu_a13_n,
      O => bram_chr_din(24)
    );
\bram_chr_din[25]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80008080"
    )
        port map (
      I0 => cartridge_ppu_a(0),
      I1 => cartridge_ppu_d(1),
      I2 => cartridge_ppu_a(1),
      I3 => cartridge_ppu_rd_n,
      I4 => cartridge_ppu_a13_n,
      O => bram_chr_din(25)
    );
\bram_chr_din[26]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80008080"
    )
        port map (
      I0 => cartridge_ppu_a(0),
      I1 => cartridge_ppu_d(2),
      I2 => cartridge_ppu_a(1),
      I3 => cartridge_ppu_rd_n,
      I4 => cartridge_ppu_a13_n,
      O => bram_chr_din(26)
    );
\bram_chr_din[27]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80008080"
    )
        port map (
      I0 => cartridge_ppu_a(0),
      I1 => cartridge_ppu_d(3),
      I2 => cartridge_ppu_a(1),
      I3 => cartridge_ppu_rd_n,
      I4 => cartridge_ppu_a13_n,
      O => bram_chr_din(27)
    );
\bram_chr_din[28]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80008080"
    )
        port map (
      I0 => cartridge_ppu_a(0),
      I1 => cartridge_ppu_d(4),
      I2 => cartridge_ppu_a(1),
      I3 => cartridge_ppu_rd_n,
      I4 => cartridge_ppu_a13_n,
      O => bram_chr_din(28)
    );
\bram_chr_din[29]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80008080"
    )
        port map (
      I0 => cartridge_ppu_a(0),
      I1 => cartridge_ppu_d(5),
      I2 => cartridge_ppu_a(1),
      I3 => cartridge_ppu_rd_n,
      I4 => cartridge_ppu_a13_n,
      O => bram_chr_din(29)
    );
\bram_chr_din[2]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"04000404"
    )
        port map (
      I0 => cartridge_ppu_a(1),
      I1 => cartridge_ppu_d(2),
      I2 => cartridge_ppu_a(0),
      I3 => cartridge_ppu_rd_n,
      I4 => cartridge_ppu_a13_n,
      O => bram_chr_din(2)
    );
\bram_chr_din[30]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80008080"
    )
        port map (
      I0 => cartridge_ppu_a(0),
      I1 => cartridge_ppu_d(6),
      I2 => cartridge_ppu_a(1),
      I3 => cartridge_ppu_rd_n,
      I4 => cartridge_ppu_a13_n,
      O => bram_chr_din(30)
    );
\bram_chr_din[31]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80008080"
    )
        port map (
      I0 => cartridge_ppu_a(0),
      I1 => cartridge_ppu_d(7),
      I2 => cartridge_ppu_a(1),
      I3 => cartridge_ppu_rd_n,
      I4 => cartridge_ppu_a13_n,
      O => bram_chr_din(31)
    );
\bram_chr_din[3]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"04000404"
    )
        port map (
      I0 => cartridge_ppu_a(1),
      I1 => cartridge_ppu_d(3),
      I2 => cartridge_ppu_a(0),
      I3 => cartridge_ppu_rd_n,
      I4 => cartridge_ppu_a13_n,
      O => bram_chr_din(3)
    );
\bram_chr_din[4]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"04000404"
    )
        port map (
      I0 => cartridge_ppu_a(1),
      I1 => cartridge_ppu_d(4),
      I2 => cartridge_ppu_a(0),
      I3 => cartridge_ppu_rd_n,
      I4 => cartridge_ppu_a13_n,
      O => bram_chr_din(4)
    );
\bram_chr_din[5]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"04000404"
    )
        port map (
      I0 => cartridge_ppu_a(1),
      I1 => cartridge_ppu_d(5),
      I2 => cartridge_ppu_a(0),
      I3 => cartridge_ppu_rd_n,
      I4 => cartridge_ppu_a13_n,
      O => bram_chr_din(5)
    );
\bram_chr_din[6]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"04000404"
    )
        port map (
      I0 => cartridge_ppu_a(1),
      I1 => cartridge_ppu_d(6),
      I2 => cartridge_ppu_a(0),
      I3 => cartridge_ppu_rd_n,
      I4 => cartridge_ppu_a13_n,
      O => bram_chr_din(6)
    );
\bram_chr_din[7]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"04000404"
    )
        port map (
      I0 => cartridge_ppu_a(1),
      I1 => cartridge_ppu_d(7),
      I2 => cartridge_ppu_a(0),
      I3 => cartridge_ppu_rd_n,
      I4 => cartridge_ppu_a13_n,
      O => bram_chr_din(7)
    );
\bram_chr_din[8]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40004040"
    )
        port map (
      I0 => cartridge_ppu_a(1),
      I1 => cartridge_ppu_a(0),
      I2 => cartridge_ppu_d(0),
      I3 => cartridge_ppu_rd_n,
      I4 => cartridge_ppu_a13_n,
      O => bram_chr_din(8)
    );
\bram_chr_din[9]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40004040"
    )
        port map (
      I0 => cartridge_ppu_a(1),
      I1 => cartridge_ppu_a(0),
      I2 => cartridge_ppu_d(1),
      I3 => cartridge_ppu_rd_n,
      I4 => cartridge_ppu_a13_n,
      O => bram_chr_din(9)
    );
\bram_prg_din[0]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"04000404"
    )
        port map (
      I0 => cartridge_cpu_a(1),
      I1 => cartridge_cpu_d(0),
      I2 => cartridge_cpu_a(0),
      I3 => cartridge_romsel_n,
      I4 => cartridge_cpu_rw,
      O => bram_prg_din(0)
    );
\bram_prg_din[10]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40004040"
    )
        port map (
      I0 => cartridge_cpu_a(1),
      I1 => cartridge_cpu_a(0),
      I2 => cartridge_cpu_d(2),
      I3 => cartridge_romsel_n,
      I4 => cartridge_cpu_rw,
      O => bram_prg_din(10)
    );
\bram_prg_din[11]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40004040"
    )
        port map (
      I0 => cartridge_cpu_a(1),
      I1 => cartridge_cpu_a(0),
      I2 => cartridge_cpu_d(3),
      I3 => cartridge_romsel_n,
      I4 => cartridge_cpu_rw,
      O => bram_prg_din(11)
    );
\bram_prg_din[12]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40004040"
    )
        port map (
      I0 => cartridge_cpu_a(1),
      I1 => cartridge_cpu_a(0),
      I2 => cartridge_cpu_d(4),
      I3 => cartridge_romsel_n,
      I4 => cartridge_cpu_rw,
      O => bram_prg_din(12)
    );
\bram_prg_din[13]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40004040"
    )
        port map (
      I0 => cartridge_cpu_a(1),
      I1 => cartridge_cpu_a(0),
      I2 => cartridge_cpu_d(5),
      I3 => cartridge_romsel_n,
      I4 => cartridge_cpu_rw,
      O => bram_prg_din(13)
    );
\bram_prg_din[14]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40004040"
    )
        port map (
      I0 => cartridge_cpu_a(1),
      I1 => cartridge_cpu_a(0),
      I2 => cartridge_cpu_d(6),
      I3 => cartridge_romsel_n,
      I4 => cartridge_cpu_rw,
      O => bram_prg_din(14)
    );
\bram_prg_din[15]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40004040"
    )
        port map (
      I0 => cartridge_cpu_a(1),
      I1 => cartridge_cpu_a(0),
      I2 => cartridge_cpu_d(7),
      I3 => cartridge_romsel_n,
      I4 => cartridge_cpu_rw,
      O => bram_prg_din(15)
    );
\bram_prg_din[16]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20002020"
    )
        port map (
      I0 => cartridge_cpu_d(0),
      I1 => cartridge_cpu_a(0),
      I2 => cartridge_cpu_a(1),
      I3 => cartridge_romsel_n,
      I4 => cartridge_cpu_rw,
      O => bram_prg_din(16)
    );
\bram_prg_din[17]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20002020"
    )
        port map (
      I0 => cartridge_cpu_d(1),
      I1 => cartridge_cpu_a(0),
      I2 => cartridge_cpu_a(1),
      I3 => cartridge_romsel_n,
      I4 => cartridge_cpu_rw,
      O => bram_prg_din(17)
    );
\bram_prg_din[18]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20002020"
    )
        port map (
      I0 => cartridge_cpu_d(2),
      I1 => cartridge_cpu_a(0),
      I2 => cartridge_cpu_a(1),
      I3 => cartridge_romsel_n,
      I4 => cartridge_cpu_rw,
      O => bram_prg_din(18)
    );
\bram_prg_din[19]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20002020"
    )
        port map (
      I0 => cartridge_cpu_d(3),
      I1 => cartridge_cpu_a(0),
      I2 => cartridge_cpu_a(1),
      I3 => cartridge_romsel_n,
      I4 => cartridge_cpu_rw,
      O => bram_prg_din(19)
    );
\bram_prg_din[1]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"04000404"
    )
        port map (
      I0 => cartridge_cpu_a(1),
      I1 => cartridge_cpu_d(1),
      I2 => cartridge_cpu_a(0),
      I3 => cartridge_romsel_n,
      I4 => cartridge_cpu_rw,
      O => bram_prg_din(1)
    );
\bram_prg_din[20]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20002020"
    )
        port map (
      I0 => cartridge_cpu_d(4),
      I1 => cartridge_cpu_a(0),
      I2 => cartridge_cpu_a(1),
      I3 => cartridge_romsel_n,
      I4 => cartridge_cpu_rw,
      O => bram_prg_din(20)
    );
\bram_prg_din[21]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20002020"
    )
        port map (
      I0 => cartridge_cpu_d(5),
      I1 => cartridge_cpu_a(0),
      I2 => cartridge_cpu_a(1),
      I3 => cartridge_romsel_n,
      I4 => cartridge_cpu_rw,
      O => bram_prg_din(21)
    );
\bram_prg_din[22]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20002020"
    )
        port map (
      I0 => cartridge_cpu_d(6),
      I1 => cartridge_cpu_a(0),
      I2 => cartridge_cpu_a(1),
      I3 => cartridge_romsel_n,
      I4 => cartridge_cpu_rw,
      O => bram_prg_din(22)
    );
\bram_prg_din[23]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20002020"
    )
        port map (
      I0 => cartridge_cpu_d(7),
      I1 => cartridge_cpu_a(0),
      I2 => cartridge_cpu_a(1),
      I3 => cartridge_romsel_n,
      I4 => cartridge_cpu_rw,
      O => bram_prg_din(23)
    );
\bram_prg_din[24]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80008080"
    )
        port map (
      I0 => cartridge_cpu_a(0),
      I1 => cartridge_cpu_d(0),
      I2 => cartridge_cpu_a(1),
      I3 => cartridge_romsel_n,
      I4 => cartridge_cpu_rw,
      O => bram_prg_din(24)
    );
\bram_prg_din[25]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80008080"
    )
        port map (
      I0 => cartridge_cpu_a(0),
      I1 => cartridge_cpu_d(1),
      I2 => cartridge_cpu_a(1),
      I3 => cartridge_romsel_n,
      I4 => cartridge_cpu_rw,
      O => bram_prg_din(25)
    );
\bram_prg_din[26]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80008080"
    )
        port map (
      I0 => cartridge_cpu_a(0),
      I1 => cartridge_cpu_d(2),
      I2 => cartridge_cpu_a(1),
      I3 => cartridge_romsel_n,
      I4 => cartridge_cpu_rw,
      O => bram_prg_din(26)
    );
\bram_prg_din[27]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80008080"
    )
        port map (
      I0 => cartridge_cpu_a(0),
      I1 => cartridge_cpu_d(3),
      I2 => cartridge_cpu_a(1),
      I3 => cartridge_romsel_n,
      I4 => cartridge_cpu_rw,
      O => bram_prg_din(27)
    );
\bram_prg_din[28]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80008080"
    )
        port map (
      I0 => cartridge_cpu_a(0),
      I1 => cartridge_cpu_d(4),
      I2 => cartridge_cpu_a(1),
      I3 => cartridge_romsel_n,
      I4 => cartridge_cpu_rw,
      O => bram_prg_din(28)
    );
\bram_prg_din[29]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80008080"
    )
        port map (
      I0 => cartridge_cpu_a(0),
      I1 => cartridge_cpu_d(5),
      I2 => cartridge_cpu_a(1),
      I3 => cartridge_romsel_n,
      I4 => cartridge_cpu_rw,
      O => bram_prg_din(29)
    );
\bram_prg_din[2]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"04000404"
    )
        port map (
      I0 => cartridge_cpu_a(1),
      I1 => cartridge_cpu_d(2),
      I2 => cartridge_cpu_a(0),
      I3 => cartridge_romsel_n,
      I4 => cartridge_cpu_rw,
      O => bram_prg_din(2)
    );
\bram_prg_din[30]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80008080"
    )
        port map (
      I0 => cartridge_cpu_a(0),
      I1 => cartridge_cpu_d(6),
      I2 => cartridge_cpu_a(1),
      I3 => cartridge_romsel_n,
      I4 => cartridge_cpu_rw,
      O => bram_prg_din(30)
    );
\bram_prg_din[31]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80008080"
    )
        port map (
      I0 => cartridge_cpu_a(0),
      I1 => cartridge_cpu_d(7),
      I2 => cartridge_cpu_a(1),
      I3 => cartridge_romsel_n,
      I4 => cartridge_cpu_rw,
      O => bram_prg_din(31)
    );
\bram_prg_din[3]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"04000404"
    )
        port map (
      I0 => cartridge_cpu_a(1),
      I1 => cartridge_cpu_d(3),
      I2 => cartridge_cpu_a(0),
      I3 => cartridge_romsel_n,
      I4 => cartridge_cpu_rw,
      O => bram_prg_din(3)
    );
\bram_prg_din[4]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"04000404"
    )
        port map (
      I0 => cartridge_cpu_a(1),
      I1 => cartridge_cpu_d(4),
      I2 => cartridge_cpu_a(0),
      I3 => cartridge_romsel_n,
      I4 => cartridge_cpu_rw,
      O => bram_prg_din(4)
    );
\bram_prg_din[5]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"04000404"
    )
        port map (
      I0 => cartridge_cpu_a(1),
      I1 => cartridge_cpu_d(5),
      I2 => cartridge_cpu_a(0),
      I3 => cartridge_romsel_n,
      I4 => cartridge_cpu_rw,
      O => bram_prg_din(5)
    );
\bram_prg_din[6]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"04000404"
    )
        port map (
      I0 => cartridge_cpu_a(1),
      I1 => cartridge_cpu_d(6),
      I2 => cartridge_cpu_a(0),
      I3 => cartridge_romsel_n,
      I4 => cartridge_cpu_rw,
      O => bram_prg_din(6)
    );
\bram_prg_din[7]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"04000404"
    )
        port map (
      I0 => cartridge_cpu_a(1),
      I1 => cartridge_cpu_d(7),
      I2 => cartridge_cpu_a(0),
      I3 => cartridge_romsel_n,
      I4 => cartridge_cpu_rw,
      O => bram_prg_din(7)
    );
\bram_prg_din[8]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40004040"
    )
        port map (
      I0 => cartridge_cpu_a(1),
      I1 => cartridge_cpu_a(0),
      I2 => cartridge_cpu_d(0),
      I3 => cartridge_romsel_n,
      I4 => cartridge_cpu_rw,
      O => bram_prg_din(8)
    );
\bram_prg_din[9]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40004040"
    )
        port map (
      I0 => cartridge_cpu_a(1),
      I1 => cartridge_cpu_a(0),
      I2 => cartridge_cpu_d(1),
      I3 => cartridge_romsel_n,
      I4 => cartridge_cpu_rw,
      O => bram_prg_din(9)
    );
\cartridge_cpu_d[0]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => cartridge_cpu_rw,
      I1 => cartridge_romsel_n,
      I2 => prg_target_byte(0),
      O => cartridge_cpu_d(0)
    );
\cartridge_cpu_d[1]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => cartridge_cpu_rw,
      I1 => cartridge_romsel_n,
      I2 => prg_target_byte(1),
      O => cartridge_cpu_d(1)
    );
\cartridge_cpu_d[2]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => cartridge_cpu_rw,
      I1 => cartridge_romsel_n,
      I2 => prg_target_byte(2),
      O => cartridge_cpu_d(2)
    );
\cartridge_cpu_d[3]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => cartridge_cpu_rw,
      I1 => cartridge_romsel_n,
      I2 => prg_target_byte(3),
      O => cartridge_cpu_d(3)
    );
\cartridge_cpu_d[4]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => cartridge_cpu_rw,
      I1 => cartridge_romsel_n,
      I2 => prg_target_byte(4),
      O => cartridge_cpu_d(4)
    );
\cartridge_cpu_d[5]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => cartridge_cpu_rw,
      I1 => cartridge_romsel_n,
      I2 => prg_target_byte(5),
      O => cartridge_cpu_d(5)
    );
\cartridge_cpu_d[6]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => cartridge_cpu_rw,
      I1 => cartridge_romsel_n,
      I2 => prg_target_byte(6),
      O => cartridge_cpu_d(6)
    );
\cartridge_cpu_d[7]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => cartridge_cpu_rw,
      I1 => cartridge_romsel_n,
      I2 => prg_target_byte(7),
      O => cartridge_cpu_d(7)
    );
\cartridge_ppu_d[0]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => cartridge_ppu_a13_n,
      I1 => cartridge_ppu_rd_n,
      I2 => chr_target_byte(0),
      O => cartridge_ppu_d(0)
    );
\cartridge_ppu_d[1]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => cartridge_ppu_a13_n,
      I1 => cartridge_ppu_rd_n,
      I2 => chr_target_byte(1),
      O => cartridge_ppu_d(1)
    );
\cartridge_ppu_d[2]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => cartridge_ppu_a13_n,
      I1 => cartridge_ppu_rd_n,
      I2 => chr_target_byte(2),
      O => cartridge_ppu_d(2)
    );
\cartridge_ppu_d[3]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => cartridge_ppu_a13_n,
      I1 => cartridge_ppu_rd_n,
      I2 => chr_target_byte(3),
      O => cartridge_ppu_d(3)
    );
\cartridge_ppu_d[4]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => cartridge_ppu_a13_n,
      I1 => cartridge_ppu_rd_n,
      I2 => chr_target_byte(4),
      O => cartridge_ppu_d(4)
    );
\cartridge_ppu_d[5]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => cartridge_ppu_a13_n,
      I1 => cartridge_ppu_rd_n,
      I2 => chr_target_byte(5),
      O => cartridge_ppu_d(5)
    );
\cartridge_ppu_d[6]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => cartridge_ppu_a13_n,
      I1 => cartridge_ppu_rd_n,
      I2 => chr_target_byte(6),
      O => cartridge_ppu_d(6)
    );
\cartridge_ppu_d[7]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => cartridge_ppu_a13_n,
      I1 => cartridge_ppu_rd_n,
      I2 => chr_target_byte(7),
      O => cartridge_ppu_d(7)
    );
\temp_cpu_data[0]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => cartridge_cpu_rw,
      I1 => cartridge_romsel_n,
      I2 => prg_target_byte(0),
      O => temp_cpu_data(0)
    );
\temp_cpu_data[0]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => bram_prg_dout(24),
      I1 => bram_prg_dout(8),
      I2 => cartridge_cpu_a(0),
      I3 => bram_prg_dout(16),
      I4 => cartridge_cpu_a(1),
      I5 => bram_prg_dout(0),
      O => prg_target_byte(0)
    );
\temp_cpu_data[1]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => cartridge_cpu_rw,
      I1 => cartridge_romsel_n,
      I2 => prg_target_byte(1),
      O => temp_cpu_data(1)
    );
\temp_cpu_data[1]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => bram_prg_dout(25),
      I1 => bram_prg_dout(9),
      I2 => cartridge_cpu_a(0),
      I3 => bram_prg_dout(17),
      I4 => cartridge_cpu_a(1),
      I5 => bram_prg_dout(1),
      O => prg_target_byte(1)
    );
\temp_cpu_data[2]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => cartridge_cpu_rw,
      I1 => cartridge_romsel_n,
      I2 => prg_target_byte(2),
      O => temp_cpu_data(2)
    );
\temp_cpu_data[2]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => bram_prg_dout(26),
      I1 => bram_prg_dout(10),
      I2 => cartridge_cpu_a(0),
      I3 => bram_prg_dout(18),
      I4 => cartridge_cpu_a(1),
      I5 => bram_prg_dout(2),
      O => prg_target_byte(2)
    );
\temp_cpu_data[3]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => cartridge_cpu_rw,
      I1 => cartridge_romsel_n,
      I2 => prg_target_byte(3),
      O => temp_cpu_data(3)
    );
\temp_cpu_data[3]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => bram_prg_dout(27),
      I1 => bram_prg_dout(11),
      I2 => cartridge_cpu_a(0),
      I3 => bram_prg_dout(19),
      I4 => cartridge_cpu_a(1),
      I5 => bram_prg_dout(3),
      O => prg_target_byte(3)
    );
\temp_cpu_data[4]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => cartridge_cpu_rw,
      I1 => cartridge_romsel_n,
      I2 => prg_target_byte(4),
      O => temp_cpu_data(4)
    );
\temp_cpu_data[4]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => bram_prg_dout(28),
      I1 => bram_prg_dout(12),
      I2 => cartridge_cpu_a(0),
      I3 => bram_prg_dout(20),
      I4 => cartridge_cpu_a(1),
      I5 => bram_prg_dout(4),
      O => prg_target_byte(4)
    );
\temp_cpu_data[5]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => cartridge_cpu_rw,
      I1 => cartridge_romsel_n,
      I2 => prg_target_byte(5),
      O => temp_cpu_data(5)
    );
\temp_cpu_data[5]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => bram_prg_dout(29),
      I1 => bram_prg_dout(13),
      I2 => cartridge_cpu_a(0),
      I3 => bram_prg_dout(21),
      I4 => cartridge_cpu_a(1),
      I5 => bram_prg_dout(5),
      O => prg_target_byte(5)
    );
\temp_cpu_data[6]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => cartridge_cpu_rw,
      I1 => cartridge_romsel_n,
      I2 => prg_target_byte(6),
      O => temp_cpu_data(6)
    );
\temp_cpu_data[6]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => bram_prg_dout(30),
      I1 => bram_prg_dout(14),
      I2 => cartridge_cpu_a(0),
      I3 => bram_prg_dout(22),
      I4 => cartridge_cpu_a(1),
      I5 => bram_prg_dout(6),
      O => prg_target_byte(6)
    );
\temp_cpu_data[7]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => cartridge_cpu_rw,
      I1 => cartridge_romsel_n,
      I2 => prg_target_byte(7),
      O => temp_cpu_data(7)
    );
\temp_cpu_data[7]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => bram_prg_dout(31),
      I1 => bram_prg_dout(15),
      I2 => cartridge_cpu_a(0),
      I3 => bram_prg_dout(23),
      I4 => cartridge_cpu_a(1),
      I5 => bram_prg_dout(7),
      O => prg_target_byte(7)
    );
\temp_ppu_data[0]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => cartridge_ppu_a13_n,
      I1 => cartridge_ppu_rd_n,
      I2 => chr_target_byte(0),
      O => temp_ppu_data(0)
    );
\temp_ppu_data[0]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => bram_chr_dout(24),
      I1 => bram_chr_dout(8),
      I2 => cartridge_ppu_a(0),
      I3 => bram_chr_dout(16),
      I4 => cartridge_ppu_a(1),
      I5 => bram_chr_dout(0),
      O => chr_target_byte(0)
    );
\temp_ppu_data[1]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => cartridge_ppu_a13_n,
      I1 => cartridge_ppu_rd_n,
      I2 => chr_target_byte(1),
      O => temp_ppu_data(1)
    );
\temp_ppu_data[1]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => bram_chr_dout(25),
      I1 => bram_chr_dout(9),
      I2 => cartridge_ppu_a(0),
      I3 => bram_chr_dout(17),
      I4 => cartridge_ppu_a(1),
      I5 => bram_chr_dout(1),
      O => chr_target_byte(1)
    );
\temp_ppu_data[2]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => cartridge_ppu_a13_n,
      I1 => cartridge_ppu_rd_n,
      I2 => chr_target_byte(2),
      O => temp_ppu_data(2)
    );
\temp_ppu_data[2]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => bram_chr_dout(26),
      I1 => bram_chr_dout(10),
      I2 => cartridge_ppu_a(0),
      I3 => bram_chr_dout(18),
      I4 => cartridge_ppu_a(1),
      I5 => bram_chr_dout(2),
      O => chr_target_byte(2)
    );
\temp_ppu_data[3]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => cartridge_ppu_a13_n,
      I1 => cartridge_ppu_rd_n,
      I2 => chr_target_byte(3),
      O => temp_ppu_data(3)
    );
\temp_ppu_data[3]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => bram_chr_dout(27),
      I1 => bram_chr_dout(11),
      I2 => cartridge_ppu_a(0),
      I3 => bram_chr_dout(19),
      I4 => cartridge_ppu_a(1),
      I5 => bram_chr_dout(3),
      O => chr_target_byte(3)
    );
\temp_ppu_data[4]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => cartridge_ppu_a13_n,
      I1 => cartridge_ppu_rd_n,
      I2 => chr_target_byte(4),
      O => temp_ppu_data(4)
    );
\temp_ppu_data[4]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => bram_chr_dout(28),
      I1 => bram_chr_dout(12),
      I2 => cartridge_ppu_a(0),
      I3 => bram_chr_dout(20),
      I4 => cartridge_ppu_a(1),
      I5 => bram_chr_dout(4),
      O => chr_target_byte(4)
    );
\temp_ppu_data[5]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => cartridge_ppu_a13_n,
      I1 => cartridge_ppu_rd_n,
      I2 => chr_target_byte(5),
      O => temp_ppu_data(5)
    );
\temp_ppu_data[5]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => bram_chr_dout(29),
      I1 => bram_chr_dout(13),
      I2 => cartridge_ppu_a(0),
      I3 => bram_chr_dout(21),
      I4 => cartridge_ppu_a(1),
      I5 => bram_chr_dout(5),
      O => chr_target_byte(5)
    );
\temp_ppu_data[6]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => cartridge_ppu_a13_n,
      I1 => cartridge_ppu_rd_n,
      I2 => chr_target_byte(6),
      O => temp_ppu_data(6)
    );
\temp_ppu_data[6]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => bram_chr_dout(30),
      I1 => bram_chr_dout(14),
      I2 => cartridge_ppu_a(0),
      I3 => bram_chr_dout(22),
      I4 => cartridge_ppu_a(1),
      I5 => bram_chr_dout(6),
      O => chr_target_byte(6)
    );
\temp_ppu_data[7]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => cartridge_ppu_a13_n,
      I1 => cartridge_ppu_rd_n,
      I2 => chr_target_byte(7),
      O => temp_ppu_data(7)
    );
\temp_ppu_data[7]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => bram_chr_dout(31),
      I1 => bram_chr_dout(15),
      I2 => cartridge_ppu_a(0),
      I3 => bram_chr_dout(23),
      I4 => cartridge_ppu_a(1),
      I5 => bram_chr_dout(7),
      O => chr_target_byte(7)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_mapper_wrapper_0_1 is
  port (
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
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_mapper_wrapper_0_1 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_mapper_wrapper_0_1 : entity is "design_1_mapper_wrapper_0_1,mapper_wrapper,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_mapper_wrapper_0_1 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of design_1_mapper_wrapper_0_1 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of design_1_mapper_wrapper_0_1 : entity is "mapper_wrapper,Vivado 2025.2";
end design_1_mapper_wrapper_0_1;

architecture STRUCTURE of design_1_mapper_wrapper_0_1 is
  signal \<const0>\ : STD_LOGIC;
  signal \<const1>\ : STD_LOGIC;
  signal \^cartridge_cpu_a\ : STD_LOGIC_VECTOR ( 14 downto 0 );
  signal \^cartridge_ppu_a\ : STD_LOGIC_VECTOR ( 13 downto 0 );
  signal \^cartridge_ppu_a13_n\ : STD_LOGIC;
  signal \^clk\ : STD_LOGIC;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of bram_chr_clk : signal is "xilinx.com:interface:bram:1.0 BRAM_CHR CLK";
  attribute X_INTERFACE_INFO of bram_chr_en : signal is "xilinx.com:interface:bram:1.0 BRAM_CHR EN";
  attribute X_INTERFACE_INFO of bram_chr_rst : signal is "xilinx.com:interface:bram:1.0 BRAM_CHR RST";
  attribute X_INTERFACE_INFO of bram_prg_clk : signal is "xilinx.com:interface:bram:1.0 BRAM_PRG CLK";
  attribute X_INTERFACE_INFO of bram_prg_en : signal is "xilinx.com:interface:bram:1.0 BRAM_PRG EN";
  attribute X_INTERFACE_INFO of bram_prg_rst : signal is "xilinx.com:interface:bram:1.0 BRAM_PRG RST";
  attribute X_INTERFACE_INFO of cartridge_ciram_a10 : signal is "user:user:cartridge:1.1 CARTRIDGE CIRAM_A10";
  attribute X_INTERFACE_INFO of cartridge_ciram_ce_n : signal is "user:user:cartridge:1.1 CARTRIDGE CIRAM_CE_N";
  attribute X_INTERFACE_INFO of cartridge_cpu_rw : signal is "user:user:cartridge:1.1 CARTRIDGE CPU_RW";
  attribute X_INTERFACE_INFO of cartridge_irq_n : signal is "user:user:cartridge:1.1 CARTRIDGE IRQ_N";
  attribute X_INTERFACE_INFO of cartridge_m2 : signal is "user:user:cartridge:1.1 CARTRIDGE M2";
  attribute X_INTERFACE_INFO of cartridge_ppu_a13_n : signal is "user:user:cartridge:1.1 CARTRIDGE PPU_A13_N";
  attribute X_INTERFACE_INFO of cartridge_ppu_rd_n : signal is "user:user:cartridge:1.1 CARTRIDGE PPU_RD_N";
  attribute X_INTERFACE_INFO of cartridge_ppu_wr_n : signal is "user:user:cartridge:1.1 CARTRIDGE PPU_WR_N";
  attribute X_INTERFACE_INFO of cartridge_romsel_n : signal is "user:user:cartridge:1.1 CARTRIDGE ROMSEL_N";
  attribute X_INTERFACE_INFO of cartridge_system_clk : signal is "user:user:cartridge:1.1 CARTRIDGE SYSTEM_CLK";
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of clk : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, FREQ_HZ 1e+08, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of bram_chr_addr : signal is "xilinx.com:interface:bram:1.0 BRAM_CHR ADDR";
  attribute X_INTERFACE_MODE of bram_chr_addr : signal is "master";
  attribute X_INTERFACE_PARAMETER of bram_chr_addr : signal is "XIL_INTERFACENAME BRAM_CHR, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1";
  attribute X_INTERFACE_INFO of bram_chr_din : signal is "xilinx.com:interface:bram:1.0 BRAM_CHR DIN";
  attribute X_INTERFACE_INFO of bram_chr_dout : signal is "xilinx.com:interface:bram:1.0 BRAM_CHR DOUT";
  attribute X_INTERFACE_INFO of bram_chr_we : signal is "xilinx.com:interface:bram:1.0 BRAM_CHR WE";
  attribute X_INTERFACE_INFO of bram_prg_addr : signal is "xilinx.com:interface:bram:1.0 BRAM_PRG ADDR";
  attribute X_INTERFACE_MODE of bram_prg_addr : signal is "master";
  attribute X_INTERFACE_PARAMETER of bram_prg_addr : signal is "XIL_INTERFACENAME BRAM_PRG, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1";
  attribute X_INTERFACE_INFO of bram_prg_din : signal is "xilinx.com:interface:bram:1.0 BRAM_PRG DIN";
  attribute X_INTERFACE_INFO of bram_prg_dout : signal is "xilinx.com:interface:bram:1.0 BRAM_PRG DOUT";
  attribute X_INTERFACE_INFO of bram_prg_we : signal is "xilinx.com:interface:bram:1.0 BRAM_PRG WE";
  attribute X_INTERFACE_INFO of cartridge_cpu_a : signal is "user:user:cartridge:1.1 CARTRIDGE CPU_ADDR";
  attribute X_INTERFACE_INFO of cartridge_cpu_d : signal is "user:user:cartridge:1.1 CARTRIDGE CPU_DATA";
  attribute X_INTERFACE_INFO of cartridge_ppu_a : signal is "user:user:cartridge:1.1 CARTRIDGE PPU_ADDR";
  attribute X_INTERFACE_INFO of cartridge_ppu_d : signal is "user:user:cartridge:1.1 CARTRIDGE PPU_DATA";
  attribute X_INTERFACE_MODE of cartridge_ppu_d : signal is "slave";
begin
  \^cartridge_cpu_a\(12 downto 0) <= cartridge_cpu_a(12 downto 0);
  \^cartridge_ppu_a\(12 downto 0) <= cartridge_ppu_a(12 downto 0);
  \^cartridge_ppu_a13_n\ <= cartridge_ppu_a13_n;
  \^clk\ <= clk;
  bram_chr_addr(12 downto 0) <= \^cartridge_ppu_a\(12 downto 0);
  bram_chr_clk <= \^clk\;
  bram_chr_en <= \<const1>\;
  bram_chr_rst <= \<const0>\;
  bram_prg_addr(12 downto 0) <= \^cartridge_cpu_a\(12 downto 0);
  bram_prg_clk <= \^clk\;
  bram_prg_en <= \<const1>\;
  bram_prg_rst <= \<const0>\;
  cartridge_ciram_a10 <= \^cartridge_ppu_a13_n\;
  cartridge_ciram_ce_n <= \<const1>\;
  cartridge_irq_n <= \<const1>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
VCC: unisim.vcomponents.VCC
     port map (
      P => \<const1>\
    );
\bram_chr_we[0]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => \^cartridge_ppu_a\(0),
      I1 => \^cartridge_ppu_a\(1),
      I2 => cartridge_ppu_wr_n,
      O => bram_chr_we(0)
    );
\bram_chr_we[1]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => \^cartridge_ppu_a\(1),
      I1 => \^cartridge_ppu_a\(0),
      I2 => cartridge_ppu_wr_n,
      O => bram_chr_we(1)
    );
\bram_chr_we[2]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => \^cartridge_ppu_a\(0),
      I1 => \^cartridge_ppu_a\(1),
      I2 => cartridge_ppu_wr_n,
      O => bram_chr_we(2)
    );
\bram_chr_we[3]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => \^cartridge_ppu_a\(0),
      I1 => \^cartridge_ppu_a\(1),
      I2 => cartridge_ppu_wr_n,
      O => bram_chr_we(3)
    );
\bram_prg_we[0]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => \^cartridge_cpu_a\(0),
      I1 => \^cartridge_cpu_a\(1),
      I2 => cartridge_cpu_rw,
      O => bram_prg_we(0)
    );
\bram_prg_we[1]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => \^cartridge_cpu_a\(1),
      I1 => \^cartridge_cpu_a\(0),
      I2 => cartridge_cpu_rw,
      O => bram_prg_we(1)
    );
\bram_prg_we[2]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => \^cartridge_cpu_a\(0),
      I1 => \^cartridge_cpu_a\(1),
      I2 => cartridge_cpu_rw,
      O => bram_prg_we(2)
    );
\bram_prg_we[3]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => \^cartridge_cpu_a\(0),
      I1 => \^cartridge_cpu_a\(1),
      I2 => cartridge_cpu_rw,
      O => bram_prg_we(3)
    );
cpu_data_dir_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => cartridge_romsel_n,
      I1 => cartridge_cpu_rw,
      O => cpu_data_dir
    );
inst: entity work.design_1_mapper_wrapper_0_1_mapper_wrapper
     port map (
      bram_chr_din(31 downto 0) => bram_chr_din(31 downto 0),
      bram_chr_dout(31 downto 0) => bram_chr_dout(31 downto 0),
      bram_prg_din(31 downto 0) => bram_prg_din(31 downto 0),
      bram_prg_dout(31 downto 0) => bram_prg_dout(31 downto 0),
      cartridge_cpu_a(1 downto 0) => \^cartridge_cpu_a\(1 downto 0),
      cartridge_cpu_d(7 downto 0) => cartridge_cpu_d(7 downto 0),
      cartridge_cpu_rw => cartridge_cpu_rw,
      cartridge_ppu_a(1 downto 0) => \^cartridge_ppu_a\(1 downto 0),
      cartridge_ppu_a13_n => \^cartridge_ppu_a13_n\,
      cartridge_ppu_d(7 downto 0) => cartridge_ppu_d(7 downto 0),
      cartridge_ppu_rd_n => cartridge_ppu_rd_n,
      cartridge_romsel_n => cartridge_romsel_n,
      temp_cpu_data(7 downto 0) => temp_cpu_data(7 downto 0),
      temp_ppu_data(7 downto 0) => temp_ppu_data(7 downto 0)
    );
ppu_data_dir_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => cartridge_ppu_rd_n,
      I1 => \^cartridge_ppu_a13_n\,
      O => ppu_data_dir
    );
end STRUCTURE;
