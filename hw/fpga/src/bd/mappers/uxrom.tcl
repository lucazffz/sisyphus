
################################################################
# This is a generated script based on design: uxrom
#
# Though there are limitations about the generated script,
# the main purpose of this utility is to make learning
# IP Integrator Tcl commands easier.
################################################################

namespace eval _tcl {
proc get_script_folder {} {
   set script_path [file normalize [info script]]
   set script_folder [file dirname $script_path]
   return $script_folder
}
}
variable script_folder
set script_folder [_tcl::get_script_folder]

################################################################
# Check if script is running in correct Vivado version.
################################################################
set scripts_vivado_version 2025.2
set current_vivado_version [version -short]

if { [string first $scripts_vivado_version $current_vivado_version] == -1 } {
   puts ""
   if { [string compare $scripts_vivado_version $current_vivado_version] > 0 } {
      catch {common::send_gid_msg -ssname BD::TCL -id 2042 -severity "ERROR" " This script was generated using Vivado <$scripts_vivado_version> and is being run in <$current_vivado_version> of Vivado. Sourcing the script failed since it was created with a future version of Vivado."}

   } else {
     catch {common::send_gid_msg -ssname BD::TCL -id 2041 -severity "ERROR" "This script was generated using Vivado <$scripts_vivado_version> and is being run in <$current_vivado_version> of Vivado. Please run the script in Vivado <$scripts_vivado_version> then open the design in Vivado <$current_vivado_version>. Upgrade the design by running \"Tools => Report => Report IP Status...\", then run write_bd_tcl to create an updated script."}

   }

   return 1
}

################################################################
# START
################################################################

# To test this script, run the following commands from Vivado Tcl console:
# source uxrom_script.tcl


# The design that will be created by this Tcl script contains the following 
# module references:
# uxrom_mapper

# Please add the sources of those modules before sourcing this Tcl script.

# If there is no project opened, this script will create a
# project, but make sure you do not have an existing project
# <./myproj/project_1.xpr> in the current working folder.

set list_projs [get_projects -quiet]
if { $list_projs eq "" } {
   create_project project_1 myproj -part xc7z020clg484-1
   set_property BOARD_PART digilentinc.com:zedboard:part0:1.1 [current_project]
}


# CHANGE DESIGN NAME HERE
variable design_name
set design_name uxrom

# If you do not already have an existing IP Integrator design open,
# you can create a design using the following command:
#    create_bd_design $design_name

# Creating design if needed
set errMsg ""
set nRet 0

set cur_design [current_bd_design -quiet]
set list_cells [get_bd_cells -quiet]

if { ${design_name} eq "" } {
   # USE CASES:
   #    1) Design_name not set

   set errMsg "Please set the variable <design_name> to a non-empty value."
   set nRet 1

} elseif { ${cur_design} ne "" && ${list_cells} eq "" } {
   # USE CASES:
   #    2): Current design opened AND is empty AND names same.
   #    3): Current design opened AND is empty AND names diff; design_name NOT in project.
   #    4): Current design opened AND is empty AND names diff; design_name exists in project.

   if { $cur_design ne $design_name } {
      common::send_gid_msg -ssname BD::TCL -id 2001 -severity "INFO" "Changing value of <design_name> from <$design_name> to <$cur_design> since current design is empty."
      set design_name [get_property NAME $cur_design]
   }
   common::send_gid_msg -ssname BD::TCL -id 2002 -severity "INFO" "Constructing design in IPI design <$cur_design>..."

} elseif { ${cur_design} ne "" && $list_cells ne "" && $cur_design eq $design_name } {
   # USE CASES:
   #    5) Current design opened AND has components AND same names.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 1
} elseif { [get_files -quiet ${design_name}.bd] ne "" } {
   # USE CASES: 
   #    6) Current opened design, has components, but diff names, design_name exists in project.
   #    7) No opened design, design_name exists in project.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 2

} else {
   # USE CASES:
   #    8) No opened design, design_name not in project.
   #    9) Current opened design, has components, but diff names, design_name not in project.

   common::send_gid_msg -ssname BD::TCL -id 2003 -severity "INFO" "Currently there is no design <$design_name> in project, so creating one..."

   create_bd_design $design_name

   common::send_gid_msg -ssname BD::TCL -id 2004 -severity "INFO" "Making design <$design_name> as current_bd_design."
   current_bd_design $design_name

}

common::send_gid_msg -ssname BD::TCL -id 2005 -severity "INFO" "Currently the variable <design_name> is equal to \"$design_name\"."

if { $nRet != 0 } {
   catch {common::send_gid_msg -ssname BD::TCL -id 2006 -severity "ERROR" $errMsg}
   return $nRet
}

set bCheckIPsPassed 1
##################################################################
# CHECK IPs
##################################################################
set bCheckIPs 1
if { $bCheckIPs == 1 } {
   set list_check_ips "\ 
xilinx.com:inline_hdl:ilconstant:1.0\
user.org:user:axi_uxrom_config:1.0\
"

   set list_ips_missing ""
   common::send_gid_msg -ssname BD::TCL -id 2011 -severity "INFO" "Checking if the following IPs exist in the project's IP catalog: $list_check_ips ."

   foreach ip_vlnv $list_check_ips {
      set ip_obj [get_ipdefs -all $ip_vlnv]
      if { $ip_obj eq "" } {
         lappend list_ips_missing $ip_vlnv
      }
   }

   if { $list_ips_missing ne "" } {
      catch {common::send_gid_msg -ssname BD::TCL -id 2012 -severity "ERROR" "The following IPs are not found in the IP Catalog:\n  $list_ips_missing\n\nResolution: Please add the repository containing the IP(s) to the project." }
      set bCheckIPsPassed 0
   }

}

##################################################################
# CHECK Modules
##################################################################
set bCheckModules 1
if { $bCheckModules == 1 } {
   set list_check_mods "\ 
uxrom_mapper\
"

   set list_mods_missing ""
   common::send_gid_msg -ssname BD::TCL -id 2020 -severity "INFO" "Checking if the following modules exist in the project's sources: $list_check_mods ."

   foreach mod_vlnv $list_check_mods {
      if { [can_resolve_reference $mod_vlnv] == 0 } {
         lappend list_mods_missing $mod_vlnv
      }
   }

   if { $list_mods_missing ne "" } {
      catch {common::send_gid_msg -ssname BD::TCL -id 2021 -severity "ERROR" "The following module(s) are not found in the project: $list_mods_missing" }
      common::send_gid_msg -ssname BD::TCL -id 2022 -severity "INFO" "Please add source files for the missing module(s) above."
      set bCheckIPsPassed 0
   }
}

if { $bCheckIPsPassed != 1 } {
  common::send_gid_msg -ssname BD::TCL -id 2023 -severity "WARNING" "Will not continue with creation of design due to the error(s) above."
  return 3
}

##################################################################
# DESIGN PROCs
##################################################################



# Procedure to create entire design; Provide argument to make
# procedure reusable. If parentCell is "", will use root.
proc create_root_design { parentCell } {

  variable script_folder
  variable design_name

  if { $parentCell eq "" } {
     set parentCell [get_bd_cells /]
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj


  # Create interface ports
  set S_AXI_CTRL [ create_bd_intf_port -mode Slave -vlnv xilinx.com:interface:aximm_rtl:1.0 -portmaps { \
   ARADDR { physical_name S_AXI_CTRL_araddr direction I left 3 right 0 } \
   ARPROT { physical_name S_AXI_CTRL_arprot direction I left 2 right 0 } \
   ARREADY { physical_name S_AXI_CTRL_arready direction O } \
   ARVALID { physical_name S_AXI_CTRL_arvalid direction I } \
   AWADDR { physical_name S_AXI_CTRL_awaddr direction I left 3 right 0 } \
   AWPROT { physical_name S_AXI_CTRL_awprot direction I left 2 right 0 } \
   AWREADY { physical_name S_AXI_CTRL_awready direction O } \
   AWVALID { physical_name S_AXI_CTRL_awvalid direction I } \
   BREADY { physical_name S_AXI_CTRL_bready direction I } \
   BRESP { physical_name S_AXI_CTRL_bresp direction O left 1 right 0 } \
   BVALID { physical_name S_AXI_CTRL_bvalid direction O } \
   RDATA { physical_name S_AXI_CTRL_rdata direction O left 31 right 0 } \
   RREADY { physical_name S_AXI_CTRL_rready direction I } \
   RRESP { physical_name S_AXI_CTRL_rresp direction O left 1 right 0 } \
   RVALID { physical_name S_AXI_CTRL_rvalid direction O } \
   WDATA { physical_name S_AXI_CTRL_wdata direction I left 31 right 0 } \
   WREADY { physical_name S_AXI_CTRL_wready direction O } \
   WSTRB { physical_name S_AXI_CTRL_wstrb direction I left 3 right 0 } \
   WVALID { physical_name S_AXI_CTRL_wvalid direction I } \
   } \
  S_AXI_CTRL ]
  set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.ARUSER_WIDTH {0} \
   CONFIG.AWUSER_WIDTH {0} \
   CONFIG.BUSER_WIDTH {0} \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.FREQ_HZ {100000000} \
   CONFIG.HAS_BRESP {1} \
   CONFIG.HAS_BURST {1} \
   CONFIG.HAS_CACHE {1} \
   CONFIG.HAS_LOCK {1} \
   CONFIG.HAS_PROT {1} \
   CONFIG.HAS_QOS {1} \
   CONFIG.HAS_REGION {1} \
   CONFIG.HAS_RRESP {1} \
   CONFIG.HAS_WSTRB {1} \
   CONFIG.ID_WIDTH {0} \
   CONFIG.INSERT_VIP {0} \
   CONFIG.MAX_BURST_LENGTH {1} \
   CONFIG.NUM_READ_OUTSTANDING {1} \
   CONFIG.NUM_READ_THREADS {1} \
   CONFIG.NUM_WRITE_OUTSTANDING {1} \
   CONFIG.NUM_WRITE_THREADS {1} \
   CONFIG.PHASE {0.0} \
   CONFIG.PROTOCOL {AXI4LITE} \
   CONFIG.READ_WRITE_MODE {READ_WRITE} \
   CONFIG.RUSER_BITS_PER_BYTE {0} \
   CONFIG.RUSER_WIDTH {0} \
   CONFIG.SUPPORTS_NARROW_BURST {0} \
   CONFIG.WUSER_BITS_PER_BYTE {0} \
   CONFIG.WUSER_WIDTH {0} \
   ] $S_AXI_CTRL
  set_property HDL_ATTRIBUTE.LOCKED {true} [get_bd_intf_ports S_AXI_CTRL]

  set BRAM_CHR_MEM [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:bram_rtl:1.0 -portmaps { \
   ADDR { physical_name BRAM_CHR_MEM_addr direction O left 12 right 0 } \
   CLK { physical_name BRAM_CHR_MEM_clk direction O } \
   DIN { physical_name BRAM_CHR_MEM_din direction O left 31 right 0 } \
   DOUT { physical_name BRAM_CHR_MEM_dout direction I left 31 right 0 } \
   EN { physical_name BRAM_CHR_MEM_en direction O } \
   RST { physical_name BRAM_CHR_MEM_rst direction O } \
   WE { physical_name BRAM_CHR_MEM_we direction O left 3 right 0 } \
   } \
  BRAM_CHR_MEM ]
  set_property -dict [ list \
   CONFIG.MASTER_TYPE {OTHER} \
   CONFIG.READ_WRITE_MODE {} \
   ] $BRAM_CHR_MEM
  set_property HDL_ATTRIBUTE.LOCKED {true} [get_bd_intf_ports BRAM_CHR_MEM]

  set BRAM_PRG_MEM [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:bram_rtl:1.0 -portmaps { \
   ADDR { physical_name BRAM_PRG_MEM_addr direction O left 14 right 0 } \
   CLK { physical_name BRAM_PRG_MEM_clk direction O } \
   DIN { physical_name BRAM_PRG_MEM_din direction O left 31 right 0 } \
   DOUT { physical_name BRAM_PRG_MEM_dout direction I left 31 right 0 } \
   EN { physical_name BRAM_PRG_MEM_en direction O } \
   RST { physical_name BRAM_PRG_MEM_rst direction O } \
   WE { physical_name BRAM_PRG_MEM_we direction O left 3 right 0 } \
   } \
  BRAM_PRG_MEM ]
  set_property -dict [ list \
   CONFIG.MASTER_TYPE {OTHER} \
   CONFIG.READ_WRITE_MODE {} \
   ] $BRAM_PRG_MEM
  set_property HDL_ATTRIBUTE.LOCKED {true} [get_bd_intf_ports BRAM_PRG_MEM]

  set S_CARTRIDGE [ create_bd_intf_port -mode Slave -vlnv user:user:cartridge_rtl:1.0 -portmaps { \
   CIRAM_A10 { physical_name S_CARTRIDGE_ciram_a10 direction O } \
   CIRAM_CE_N { physical_name S_CARTRIDGE_ciram_ce_n direction O } \
   CPU_ADDR { physical_name S_CARTRIDGE_cpu_addr direction I left 14 right 0 } \
   CPU_DATA_OUT { physical_name S_CARTRIDGE_cpu_data_out direction O left 7 right 0 } \
   CPU_RW { physical_name S_CARTRIDGE_cpu_rw direction I } \
   IRQ_N { physical_name S_CARTRIDGE_irq_n direction O } \
   PPU_ADDR { physical_name S_CARTRIDGE_ppu_addr direction I left 13 right 0 } \
   PPU_DATA_OUT { physical_name S_CARTRIDGE_ppu_data_out direction O left 7 right 0 } \
   PPU_RD_N { physical_name S_CARTRIDGE_ppu_rd_n direction I } \
   ROMSEL_N { physical_name S_CARTRIDGE_romsel_n direction I } \
   } \
  S_CARTRIDGE ]
  set_property HDL_ATTRIBUTE.LOCKED {true} [get_bd_intf_ports S_CARTRIDGE]


  # Create ports
  set aresetn [ create_bd_port -dir I aresetn ]
  set id [ create_bd_port -dir O -from 7 -to 0 id ]
  set clk [ create_bd_port -dir I clk ]

  # Create instance: ilconstant_1, and set properties
  set ilconstant_1 [ create_bd_cell -type inline_hdl -vlnv xilinx.com:inline_hdl:ilconstant:1.0 ilconstant_1 ]
  set_property -dict [list \
    CONFIG.CONST_VAL {2} \
    CONFIG.CONST_WIDTH {8} \
  ] $ilconstant_1


  # Create instance: uxrom_mapper_0, and set properties
  set block_name uxrom_mapper
  set block_cell_name uxrom_mapper_0
  if { [catch {set uxrom_mapper_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $uxrom_mapper_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: axi_uxrom_config_0, and set properties
  set axi_uxrom_config_0 [ create_bd_cell -type ip -vlnv user.org:user:axi_uxrom_config:1.0 axi_uxrom_config_0 ]

  # Create instance: ilconstant_0, and set properties
  set ilconstant_0 [ create_bd_cell -type inline_hdl -vlnv xilinx.com:inline_hdl:ilconstant:1.0 ilconstant_0 ]

  # Create interface connections
  connect_bd_intf_net -intf_net S_AXI_CTRL_1 [get_bd_intf_ports S_AXI_CTRL] [get_bd_intf_pins axi_uxrom_config_0/S00_AXI]
  connect_bd_intf_net -intf_net S_CARTRIDGE_1 [get_bd_intf_ports S_CARTRIDGE] [get_bd_intf_pins uxrom_mapper_0/S_CARTRIDGE]
  connect_bd_intf_net -intf_net uxrom_mapper_0_BRAM_CHR_ROM [get_bd_intf_ports BRAM_CHR_MEM] [get_bd_intf_pins uxrom_mapper_0/BRAM_CHR_ROM]
  connect_bd_intf_net -intf_net uxrom_mapper_0_BRAM_PRG_ROM [get_bd_intf_ports BRAM_PRG_MEM] [get_bd_intf_pins uxrom_mapper_0/BRAM_PRG_ROM]

  # Create port connections
  connect_bd_net -net axi_uxrom_config_0_nametable_arrangement_sel  [get_bd_pins axi_uxrom_config_0/nametable_arrangement_sel] \
  [get_bd_pins uxrom_mapper_0/nametable_arrangement_sel]
  connect_bd_net -net axi_uxrom_config_0_prg_size_sel  [get_bd_pins axi_uxrom_config_0/prg_size_sel] \
  [get_bd_pins uxrom_mapper_0/prg_size_sel]
  connect_bd_net -net ilconstant_0_dout  [get_bd_pins ilconstant_0/dout] \
  [get_bd_pins uxrom_mapper_0/en]
  connect_bd_net -net ilconstant_1_dout  [get_bd_pins ilconstant_1/dout] \
  [get_bd_ports id]
  connect_bd_net -net mclk_1  [get_bd_ports clk] \
  [get_bd_pins axi_uxrom_config_0/s00_axi_aclk] \
  [get_bd_pins uxrom_mapper_0/clk]
  connect_bd_net -net s_axi_resetn_1  [get_bd_ports aresetn] \
  [get_bd_pins axi_uxrom_config_0/s00_axi_aresetn]

  # Create address segments
  assign_bd_address -offset 0x44A00000 -range 0x00010000 -target_address_space [get_bd_addr_spaces S_AXI_CTRL] [get_bd_addr_segs axi_uxrom_config_0/S00_AXI/S00_AXI_reg] -force


  # Restore current instance
  current_bd_instance $oldCurInst

  validate_bd_design
  save_bd_design
}
# End of create_root_design()


##################################################################
# MAIN FLOW
##################################################################

create_root_design ""


