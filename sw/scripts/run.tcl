# =============================================================================
# run.tcl
# Programs the FPGA and uploads the ELF to the ARM core via XSDB.
# =============================================================================
set root_dir [file normalize [file dirname [info script]]/../]
source ${root_dir}/../scripts/shared.tcl

if {$argc < 1} {
    puts "Usage: [info script] <platform path> <elf path>"
    exit 1
}

set platform_dir [lindex $argv 0]
set target [lindex $argv 1]

set log "\[sisyphus\]"
set bitstream $platform_dir/hw/sdt/sisyphus.bit
set ps7_init_script $platform_dir/hw/sdt/ps7_init.tcl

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
if {![file exists $ps7_init_script]} {
	fatal "Init script not found at $ps7_init_script: ensure Vitis platform is built"
}

source $ps7_init_script
ps7_init
ps7_post_config

targets -set -filter {name =~ "xc7z*"}
log "Writing bitstream $bitstream to FPGA"
if {![file exists $bitstream]} {
	fatal "Bitstream not found at $bitstream: ensure Vitis platform is built"
}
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
