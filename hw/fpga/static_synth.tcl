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
set_property ip_repo_paths [list "$ip_repo_dir"] [current_project]
update_ip_catalog -rebuild

set verilog_files [glob -nocomplain -directory "$rtl_dir" *.v *.sv *.vhd]
if {[llength $verilog_files] > 0} {
    read_verilog $verilog_files
}

puts [get_files]

# set nrom_bd $src_dir/bd/nrom/nrom.bd

# Read the static BD directly from version control
read_bd $static_bd
open_bd_design [get_files $static_bd]
set_property HD.RECONFIGURABLE true [get_bd_cells $rm_cell]
set_property synth_checkpoint_mode None [get_files $static_bd]
generate_target synthesis [get_files $static_bd]
close_bd_design [current_bd_design]
# generate_target synthesis [get_files $nrom_bd]
puts [make_wrapper -import -top -files [get_files $static_bd]]

set_property top $top_wrapper [current_fileset]
 
set xdc_files [glob -nocomplain -directory "$constr_dir" *.xdc]
if {[llength $xdc_files] > 0} {
    read_xdc $xdc_files
}

# Mark the RM cell so Vivado treats it as a reconfigurable partition

synth_design \
    -top      $top_wrapper \
    -part     $part \
    -directive Default


write_checkpoint -force $out_dcp
puts "Wrote: $out_dcp"

close_project
