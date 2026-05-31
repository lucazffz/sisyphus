# =============================================================================
# static_synth.tcl
# Synthesize the static BD wrapper with the RM cell left as a black box.
#
# Produces:
#   build/synth/static/<top_wrapper>.dcp
#
# Usage:
#   vivado -mode batch -source scripts/static_synth.tcl
# =============================================================================

source [file join [file dirname [info script]] settings.tcl]

set out_dcp "$synth_dir/static/${top_wrapper}.dcp"

if {[file exists $out_dcp]} {
    puts "Static synth checkpoint already exists — skipping."
    puts "  $out_dcp"
    return
}

file mkdir "$synth_dir/static"

create_project -in_memory -part $part
set_property BOARD_PART $board [current_project]
set_property source_mgmt_mode All [current_project] ;# infer RTL modules in BD

set_property ip_repo_paths $ip_repo_dir [current_project]
update_ip_catalog


set hdl_files [glob -nocomplain -directory "$rtl_dir" *.v *.sv *.vhd]
if {[llength $hdl_files] > 0} {
    read_verilog $hdl_files
}

set xdc_files [glob -nocomplain -directory "$constrs_dir" *.xdc]
if {[llength $xdc_files] > 0} {
    read_xdc $xdc_files
}

puts [get_files]

set nrom_bd $src_dir/bd/nrom/nrom.bd

# set static_bd_tcl "system_top.tcl"

# Read the static BD directly from version control
read_bd $static_bd
read_bd $nrom_bd

# open_bd_design [get_files $static_bd]
# get_interfaces
# validate_bd_design


# source $static_bd_tcl

# generate_target synthesis [get_files $nrom_bd]
# puts [make_wrapper -import -top -files [get_files $nrom_bd]]

# set_property HD.RECONFIGURABLE true [get_bd_cells $rm_cell]
set_property synth_checkpoint_mode None [get_files $static_bd]
generate_target synthesis [get_files $static_bd]

puts [make_wrapper -import -top -files [get_files $static_bd]]
set_property top $top_wrapper [current_fileset]

# open_bd_design [get_files $static_bd]
# synth_design -rtl -name rtl_1
# update_design -cells [get_bd_cells $rm_cell] -black_box
# close_bd_design [current_bd_design]

 

# Mark the RM cell so Vivado treats it as a reconfigurable partition

# synth_design \
#     -top      "nrom_wrapper"\
#     -part     $part \
#     -directive Default

synth_design \
    -top      $top_wrapper \
    -part     $part \
    -directive Default


# write_checkpoint -force $out_dcp
# puts "Wrote: $out_dcp"

close_project
