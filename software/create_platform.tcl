# usage: xsct create_platform.tcl <xsa_path> <platform_name> <workspace_dir>
set xsa_path [lindex $argv 0]
set platform_name [lindex $argv 1]
set workspace_dir [lindex $argv 2]

setws $workspace_dir

platform create \
	-name $platform_name \
	-hw $xsa_path \
	-os standalone \
	-proc ps7_cortexa9_0 \
	-arch 32-bit

bsp setlib -name xilffs -option use_find true
bsp config use_lfn 1

platform generate
