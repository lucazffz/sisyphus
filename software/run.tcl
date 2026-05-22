set platform_dir $env(SIS_PLATFORM_DIR)
set target $env(SIS_TARGET)
set mode [lindex $argv 0]

connect
puts [targets]

targets 4
fpga -file ${platform_dir}/hw/sdt/sisyphus.bit

targets 1
source ${platform_dir}/hw/sdt/ps7_init.tcl
ps7_init
ps7_post_config

targets 2
rst -processor

dow ${target}.elf
con
	
if { $mode == "debug" } {
	xsdbserver start -port 1234
}

