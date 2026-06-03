# =============================================================================
# shared.tcl
# Shared Vivado project settings — sourced by all build scripts.
# =============================================================================
set root_dir [file normalize [file dirname [info script]]/../]
source ${root_dir}/../../scripts/shared.tcl

# part / board
set part        $::env(PART_NUMBER)
set board       $::env(BOARD_PART)
set name        $::env(NAME)

# directory layout
set src_dir     "$root_dir/src"          
set constrs_dir  "$root_dir/constrs"       
set build_dir   "$root_dir/build"        

set bd_dir      "$src_dir/bd"            
set rtl_dir     "$src_dir/rtl"           
set mem_dir     "$src_dir/mem"           
set sim_dir     "$src_dir/sim"           
set ip_repo_dir "$src_dir/ip_repo"

set synth_dir   "$build_dir/synth"
set impl_dir    "$build_dir/impl"
set bit_dir     "$build_dir/bitstreams"

set static_bd   "$bd_dir/system_top/system_top.bd"

# design names
set top_bd_name         "system_top"
set top_wrapper         "${top_bd_name}_wrapper"
set target_constrs_name "constraints"

# reconfigurable partition cell name as it appears in the block design
set rm_cell "mapper_heir/mapper"

# synthesis / implementation options
set synth_strategy  "Vivado Synthesis Defaults"
set impl_strategy   "Vivado Implementation Defaults"
set jobs            4

# Mappers (reconfigurable modules)
# the first entry becomes the parent configuration used for static impl
set mappers      {nrom sxrom uxrom}
