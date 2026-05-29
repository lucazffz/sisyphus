# =============================================================================
# settings.tcl
# Shared project settings — sourced by all build scripts.
# =============================================================================

# ---------------------------------------------------------------------------
# Part / board
# ---------------------------------------------------------------------------
set part        "xc7z020clg484-1"
set board       "digilentinc.com:zedboard:part0:1.1"

# ---------------------------------------------------------------------------
# Directory layout
# ---------------------------------------------------------------------------
set root_dir    [file normalize [file dirname [info script]]/]

set src_dir     "$root_dir/src"          ;# HDL sources (.v / .sv)
set bd_dir      "$src_dir/bd"            ;# Block design Tcl export per mapper
set rtl_dir     "$src_dir/rtl"           ;
set constr_dir "$root_dir/constr"       ;# XDC files
set ip_repo_dir "$src_dir/ip_repo"
set build_dir   "$root_dir/build"        ;# All generated outputs land here

set synth_dir   "$build_dir/synth"
set impl_dir    "$build_dir/impl"
set bit_dir     "$build_dir/bitstreams"

set static_bd   "$bd_dir/system_top/system_top.bd"

# ---------------------------------------------------------------------------
# Design names
# ---------------------------------------------------------------------------
set top_bd_name  "system_top"
set top_wrapper  "${top_bd_name}_wrapper"

# Reconfigurable partition cell name as it appears in the block design
set rm_cell      "mapper_heir/mapper"

# ---------------------------------------------------------------------------
# Mappers (Reconfigurable Modules)
# The first entry becomes the parent configuration used for static impl.
# ---------------------------------------------------------------------------
set mappers      {}

# Per-mapper block design Tcl script
proc mapper_bd_script {mapper} {
    global bd_dir
    return "$bd_dir/${mapper}_bd.tcl"
}

# Per-mapper XDC constraints
proc mapper_constrs {mapper} {
    global constrs_dir
    set files [list "$constrs_dir/pins.xdc" "$constrs_dir/timing.xdc"]
    set pblock "$constrs_dir/pblock_${mapper}.xdc"
    if {[file exists $pblock]} { lappend files $pblock }
    return $files
}

# ---------------------------------------------------------------------------
# Synthesis / implementation options
# ---------------------------------------------------------------------------
set synth_strategy  "Vivado Synthesis Defaults"
set impl_strategy   "Vivado Implementation Defaults"
set jobs            4
