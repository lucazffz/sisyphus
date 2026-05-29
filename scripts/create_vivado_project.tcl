set project_dir $env(SIS_VIVADO_PROJECT_DIR)
set root_dir $env(SIS_FPGA_DIR)
set part_number $env(SIS_PART_NUMBER)
set board_part $env(SIS_BOARD_PART)
set project_name $env(SIS_VIVADO_PROJECT)

if {[file exists $project_dir]} {
    file delete -force $project_dir
}

file mkdir $project_dir

create_project $project_name $project_dir -part $part_number -force

set_property board_part $board_part [current_project]


# add synthesizable hdl sources
set hdl_files [glob -nocomplain -directory "$root_dir/src/rtl" *.v *.sv *.vhd]
if {[llength $hdl_files] > 0} {
    add_files -norecurse -fileset [get_filesets sources_1] $hdl_files
}

# add memory sources
# set mem_files [glob -nocomplain -directory "$root_dir/src/mem" *.mem *.coe]
# if {[llength $mem_files] > 0} {
#     add_files -fileset [get_filesets sources_1] $mem_files
# }

# add block designs (.bd)
set bd_files [glob -nocomplain -join "$root_dir/src/bd" "*" "*.bd"]
if {[llength $bd_files] > 0} {
    add_files -fileset [get_filesets sources_1] $bd_files
}


# add ip cores (.xci)
# set ip_files [glob -nocomplain -directory "$root_dir/src/ip" *.xci]
# if {[llength $ip_files] > 0} {
#     read_ip $ip_files
# }

# add constraints (.xdc)
set xdc_files [glob -nocomplain -directory "$root_dir/constr" *.xdc]
if {[llength $xdc_files] > 0} {
    add_files -fileset [get_filesets constrs_1] $xdc_files
}

# add simulation sources
# set sim_files [glob -nocomplain -directory "$root_dir/sim" *.sv *.v]
# if {[llength $sim_files] > 0} {
#     add_files -fileset [get_filesets sim_1] $sim_files
# }

# add ip repository
set_property ip_repo_paths "$root_dir/src/ip_repo" [current_project]
update_ip_catalog

make_wrapper -files [get_files system_top.bd] -top -import
set_property top system_top_wrapper [get_filesets source_1]


set_property target_constrs_file [get_files "$root_dir/constr/constraints.xdc"] [current_fileset -constrset]

puts "Project $project_name created successfully in $project_dir"
