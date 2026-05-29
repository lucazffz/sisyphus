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

# Read the static BD directly from version control
read_bd $static_bd
set_property synth_checkpoint_mode None [get_files $static_bd]
generate_target all [get_files $static_bd]
make_wrapper -files [get_files $static_bd] -top
set_property TOP $top_wrapper [current_fileset]
 
set xdc_files [glob -nocomplain -directory "$root_dir/constr" *.xdc]
if {[llength $xdc_files] > 0} {
    add_files -fileset [get_filesets constrs_1] $xdc_files
}

# Mark the RM cell so Vivado treats it as a reconfigurable partition
set_property HD.RECONFIGURABLE true [get_cells $rm_cell]

synth_design \
    -top      $top_wrapper \
    -part     $part \
    -directive Default

write_checkpoint -force $out_dcp
puts "Wrote: $out_dcp"

close_project
