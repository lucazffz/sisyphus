# =============================================================================
# settings.tcl
# Shared project settings — sourced by all build scripts.
# =============================================================================

# part / board
set part        "xc7z020clg484-1"
set board       "digilentinc.com:zedboard:part0:1.1"

# directory layout
set root_dir    [file normalize [file dirname [info script]]/]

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
set rm_cell      "mapper_heir/mapper"

# synthesis / implementation options
set synth_strategy  "Vivado Synthesis Defaults"
set impl_strategy   "Vivado Implementation Defaults"
set jobs            4

# Mappers (reconfigurable modules)
# the first entry becomes the parent configuration used for static impl
set mappers      {nrom sxrom uxrom}

# helper functions
proc fatal {msg} {
    set frame [info frame -1]
    set file [dict get $frame file]
    set line [dict get $frame line]
    puts stderr "\033\[31m\[Sisyphus\] FATAL: $msg ($file:$line)\033\[0m"
    exit 1
}

proc warn {msg} {
    puts "\033\[33m\[Sisyphus\] WARN: $msg\033\[0m"
}

proc log {msg} {
    puts "\033\[34m\[Sisyphus\] INFO: $msg\033\[0m"
}
