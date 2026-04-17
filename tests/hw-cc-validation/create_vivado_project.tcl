set origin_dir [file normalize [file dirname [info script]]]
set build_dir "$origin_dir/vivado"
set rom_dir "$origin_dir/rom"

set project_name "test"
set part_number "xc7z020clg484-1" ;# Zync 7000
set board_part "digilentinc.com:zedboard:part0:1.1" ;# Diligent Zedboard

if {[file exists $build_dir]} {
    file delete -force $build_dir
}

file mkdir $build_dir

create_project $project_name $build_dir -part $part_number -force

add_files nrom.v mem.v $rom_dir/simple-store.mem $rom_dir/advanced-store.mem -fileset [get_filesets sources_1]
add_files testbench.v testbench_behav_waveform.wcfg -fileset [get_filesets sim_1]
add_files constraints.xdc -fileset [get_filesets constrs_1]

set_property board_part $board_part [current_project]
set_property target_constrs_file constraints.xdc [current_fileset -constrset]
set_property top nrom [current_fileset]

puts "Project $project_name created successfully in $build_dir"
