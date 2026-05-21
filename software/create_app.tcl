# usage: xsct create_platform.tcl <platform_name> <app_name> <workspace_dir> <src_dir>
set platform_name [lindex $argv 0]
set app_name [lindex $argv 1]
set workspace_dir [lindex $argv 2]
set src_dir [lindex $argv 3]

setws $workspace_dir

app create \
	-name $app \
	-platform $platform_name \
	-domain standalone_domain \
	-template "Empty Application"

# remove template files if any
foreach f [glob -nocomplain $workspace_dir/$app_name/src/*] {
	file delete $f
}

foreach f [glob $src_dir/*.c] {
	file copy -force $f $workspace_dir/$app_name/src/
}

foreach f [glob $src_dir/*.h] {
	file copy -force $f $workspace_dir/$app_name/src/
}

app build -name $app_name
