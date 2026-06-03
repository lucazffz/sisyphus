# =============================================================================
# mapper_rm_synth.tcl
# Out-of-context synthesis for a single mapper RM.
#
# Produces:
#   build/synth/<mapper>/<mapper>_rm.dcp
#
# Usage:
#   vivado -mode batch -source scripts/mapper_rm_synth.tcl -tclargs <mapper>
#
# Example:
#   vivado -mode batch -source scripts/mapper_rm_synth.tcl -tclargs nrom
#   vivado -mode batch -source scripts/mapper_rm_synth.tcl -tclargs uxrom
#   vivado -mode batch -source scripts/mapper_rm_synth.tcl -tclargs mmc1
# =============================================================================

set_msg_config -severity INFO -suppress
source [file join [file dirname [info script]] shared.tcl]

# validate args
if {$argc < 1} {
    fatal "Missing argument. Usage: vivado -mode batch -source rm_synth.tcl -tclargs <mapper>"
}

set mapper [lindex $argv 0]

if {$mapper ni $mappers} {
    fatal "Unknown mapper '$mapper'. Valid options: $mappers"
}

set out_dcp "$synth_dir/${mapper}/${mapper}_rm.dcp"

# if {[file exists $out_dcp]} {
#     log "Nothing to do. Synth checkpoint already exists for '$mapper' at $out_dcp"
#     return
# }

file mkdir "$synth_dir/$mapper"

create_project -in_memory -part $part
set_property BOARD_PART $board [current_project]

set_property ip_repo_paths $ip_repo_dir [current_project]
update_ip_catalog

# mapper rtl might not have the same name as cartridge bd
# (e.g. sxrom using mmc1) just read all rtl files
set hdl_files [glob -nocomplain -directory "$rtl_dir" *.v *.sv *.vhd]
if {[llength $hdl_files] > 0} {
    read_verilog $hdl_files
}
set bd_file $bd_dir/$mapper/$mapper.bd
read_bd $bd_file
set_property synth_checkpoint_mode None [get_files $bd_file]
generate_target synthesis [get_files $bd_file]
make_wrapper -import -files [get_files $bd_file] -top
set_property TOP "${mapper}_wrapper" [current_fileset]

# OOC mode: synthesize without the static shell so the netlist is portable
# and carries no global routing assumptions
synth_design \
    -top       "${mapper}_wrapper" \
    -part      $part \
    -mode      out_of_context \
    -directive Default

write_checkpoint -force $out_dcp
log "Wrote checkpoint at $out_dcp"

close_project
