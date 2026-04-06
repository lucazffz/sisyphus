set project_name "sisyphus"
set origin_dir [file normalize [file dirname [info script]]]
set build_dir "$origin_dir/vivado"
set rom_dir "$origin_dir/vivado"
set part_number "xc7z020clg484-1" ;# Zync 7000
set board_part "digilentinc.com:zedboard:part0:1.1" ;# Diligent Zedboard

if {[file exists $build_dir]} {
    file delete -force $build_dir
}

file mkdir $build_dir

create_project $project_name $build_dir -part $part_number -force

set_property board_part $board_part [current_project]

# add synthesizable hdl sources
set hdl_files [glob -nocomplain -directory "$origin_dir/src/rtl" *.v *.sv *.vhd]
if {[llength $hdl_files] > 0} {
    add_files -norecurse -fileset [get_filesets sources_1] $hdl_files
}

# add memory sources
set mem_files [glob -nocomplain -directory "$origin_dir/src/mem" *.mem *,coe]
if {[llength $mem_files] > 0} {
    add_files -fileset [get_filesets sources_1] $mem_files
}

# add block designs (.bd)
set bd_files [glob -nocomplain -join "$origin_dir/src/bd" "*" "*.bd"]
if {[llength $bd_files] > 0} {
    add_files -fileset [get_filesets sources_1] $bd_files
}


# add ip cores (.xci)
set ip_files [glob -nocomplain -directory "$origin_dir/src/ip" *.xci]
if {[llength $ip_files] > 0} {
    read_ip $ip_files
}

# add constraints (.xdc)
set xdc_files [glob -nocomplain -directory "$origin_dir/constr" *.xdc]
if {[llength $xdc_files] > 0} {
    add_files -fileset [get_filesets constrs_1] $xdc_files
}

# add simulation sources
set sim_files [glob -nocomplain -directory "$origin_dir/sim" *.sv *.v]
if {[llength $sim_files] > 0} {
    add_files -fileset [get_filesets sim_1] $sim_files
}

# add ip repository
set_property ip_repo_paths "$origin_dir/src/ip_repo" [current_project]
update_ip_catalog

# set bd ./src/bd/design_1/design_1.bd
make_wrapper -files [get_files design_1.bd] -top -import

set_property target_constrs_file [get_files "$origin_dir/constr/mem_test_led_sw.xdc"] [current_fileset -constrset]

puts "Project $project_name created successfully in $build_dir"
