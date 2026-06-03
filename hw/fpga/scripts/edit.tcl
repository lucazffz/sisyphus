# =============================================================================
# edit.tcl
# Opens (or creates) the Vivado block design project for interactive editing.
#
# The generated 'edit' project is TEMPORARY and not version controlled.
# For changes to block designs to be saved, TCL scripts must be exported
# from Vivado and placed under the 'hw/fpga/src/bd' directory.
#
# Usage:
#   vivado -mode batch -script scripts/edit.tcl -notrace
# =============================================================================
set_msg_config -severity INFO -suppress
set_msg_config -id {[Board 49-26]} -limit 5
source [file join [file dirname [info script]] shared.tcl]

set project_name edit
set project_dir $build_dir/_${project_name}_project

if {[file exists $project_dir]} {
    set xpr $project_dir/${project_name}.xpr
    log "Project already exist, opening $xpr"
    open_project $xpr -part $part
    start_gui
    return
}

log "No previous project exist, creating at $project_dir"
file mkdir $project_dir
create_project $project_name $project_dir -part $part -force
set_property board_part $board [current_project]
# set_property source_mgmt_mode All [current_project] ;# infer RTL modules in BD

# add ip repository
set_property ip_repo_paths $ip_repo_dir [current_project]
update_ip_catalog

# add synthesizable hdl sources
set hdl_files [glob -nocomplain -directory $rtl_dir *.v *.sv *.vhd]
set mapper_hdl_files [glob -nocomplain -directory $rtl_dir/mappers *.v *.sv *.vhd]
if {[llength $hdl_files] > 0} {
    add_files -norecurse -fileset [get_filesets sources_1] [concat $hdl_files $mapper_hdl_files]
}

# add memory sources
set mem_files [glob -nocomplain -directory $mem_dir *.mem *.coe]
if {[llength $mem_files] > 0} {
    add_files -fileset [get_filesets sources_1] $mem_files
}

# add constraints (.xdc)
set xdc_files [glob -nocomplain -directory $constrs_dir *.xdc]
if {[llength $xdc_files] > 0} {
    add_files -fileset [get_filesets constrs_1] $xdc_files
}

# add simulation sources
set sim_files [glob -nocomplain -directory $sim_dir *.sv *.v]
if {[llength $sim_files] > 0} {
    add_files -fileset [get_filesets sim_1] $sim_files
}

# source bd scripts
# NOTE: order matters. Child BDs must be sourced before parent
set bd_scripts [glob -nocomplain -directory $bd_dir *.tcl]
set mapper_bd_scripts [glob -nocomplain -directory ${bd_dir}/mappers *.tcl]
foreach script [concat $mapper_bd_scripts $bd_scripts] {
    source $script
}

make_wrapper -force -top -import -files [get_files ${top_bd_name}.bd]
set_property top $top_wrapper [current_fileset]

set_property target_constrs_file                        \
    [get_files "$constrs_dir/${target_constrs_name}.xdc"] \
    [current_fileset -constrset]

log "Project '$project_name' created successfully at $project_dir"

start_gui
