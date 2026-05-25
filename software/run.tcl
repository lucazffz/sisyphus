set platform_dir $env(SIS_PLATFORM_DIR)
set target $env(SIS_TARGET)
set log [expr {[info exists env(SIS_LOG)] ? $env(SIS_LOG) : "[Sisyphus]"}]

proc fatal {msg} {
    global log
    set frame [info frame -1]
    set file [dict get $frame file]
    set line [dict get $frame line]
    puts "\033\[31m$log $msg ($file:$line)\033\[0m"
    exit 1
}

if {![info exists env(SIS_PLATFORM_DIR)]} { fatal "SIS_PLATFORM_DIR not set" }
if {![info exists env(SIS_TARGET)]} { fatal "SIS_TARGET not set" }

set bitstream $platform_dir/hw/sdt/sisyphus.bit
set ps7_init_script $platform_dir/hw/sdt/ps7_init.tcl

if {[catch {connect} err]} {
	fatal "Failed to connect to hw_server: $err"
}

if {[llength [targets]] == 0} {
	fatal "No targets available: ensure that ZedBoard is connected"
}

puts "$log Available targets:\n[targets]\n"

targets -set -filter {name =~ "xc7z*"}
puts "$log Writing bitstream $bitstream to FPGA"
if {![file exists $bitstream]} {
	fatal "Bitstream not found at $bitstream: ensure Vitis platform is built"
}
if {[catch {fpga -file $bitstream} err]} {
	fatal "Failed to configure fpga: $err"
}

targets -set -filter {name = "APU"}
puts "$log Running $ps7_init_script on APU"
if {![file exists $ps7_init_script]} {
	fatal "Init script not found at $ps7_init_script: ensure Vitis platform is built"
}
source $ps7_init_script
ps7_init
ps7_post_config

targets -set -filter {name =~ "ARM*#0"}
puts "$log Resetting ARM core #0"
if {[catch {rst -processor} err]} {
	fatal "Failed to reset processing system: $err"
}

puts "$log Uploading $target.elf"
dow ${target}.elf
if {[catch {verify ${target}.elf} err ]} {
	fatal "ELF was not successfully uploaded: $err"
}
con

disconnect
