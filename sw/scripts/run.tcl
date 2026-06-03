# =============================================================================
# run.tcl
# Programs the FPGA and uploads the ELF to the ARM core via XSDB.
#
# Usage:
#   xsdb scripts/run.tcl <platform_workspace> <elf>
# =============================================================================
set root_dir [file normalize [file dirname [info script]]/../]
source ${root_dir}/../scripts/shared.tcl

if {$argc < 1} {
    puts "Usage: [info script] <platform_workspace> <elf>"
    exit 1
}

# workspace and platform are assumed to have the same name
set workspace [lindex $argv 0]
set platform [file tail $workspace]
set target [lindex $argv 1]

set log "\[sisyphus\]"
set bitstream $workspace/$platform/hw/sdt/sisyphus.bit
set ps7_init_script $workspace/$platform/hw/sdt/ps7_init.tcl

if {![file exists $bitstream]} {
	fatal "Bitstream not found at $bitstream: ensure Vitis platform is built"
}

if {![file exists $ps7_init_script]} {
	fatal "Init script not found at $ps7_init_script: ensure Vitis platform is built"
}

if {[catch {connect} err]} {
	fatal "Failed to connect to hw_server: $err"
}

if {[llength [targets]] == 0} {
	fatal "No targets available: ensure that ZedBoard is connected"
}

log "Available targets:\n[targets]\n"

targets -set -filter {name =~ "APU"}
log "Resetting system"
if {[catch {rst -system} err]} {
	fatal "Failed to reset system: $err"
}

log "Running $ps7_init_script on APU"
source $ps7_init_script
ps7_init
ps7_post_config

targets -set -filter {name =~ "xc7z*"}
log "Writing bitstream $bitstream to FPGA"
if {[catch {fpga -file $bitstream} err]} {
	fatal "Failed to configure fpga: $err"
}

targets -set -filter {name =~ "ARM*#0"}
log "Uploading $target"
dow ${target}
if {[catch {verify ${target}} err ]} {
	fatal "ELF was not successfully uploaded: $err"
}
con

disconnect
