# Non-project based Vivado build script
# Synthesizes, implements, and generates DFX partial bitstreams for all three
# mapper configurations (nrom, sxrom, uxrom), then exports an XSA.
#
# DFX flow summary:
#   1. Synthesize static region (system_top with RM black-boxed)
#   2. Synthesize each RM OOC (nrom, sxrom, uxrom)
#   3. Implement config 1 (static + nrom): generate full + partial nrom bitstream
#   4. Lock static region DCP
#   5. Implement config 2 (locked static + sxrom): generate partial sxrom bitstream
#   6. Implement config 3 (locked static + uxrom): generate partial uxrom bitstream
#   7. Verify all configurations with pr_verify
#   8. Export XSA with all bitstreams
#
# Required environment variables (same as create_vivado_project.tcl plus SIS_BUILD_DIR):
#   SIS_FPGA_DIR         - path to hw/fpga
#   SIS_PART_NUMBER      - FPGA part (e.g. xc7z020clg484-1)
#   SIS_BOARD_PART       - board part string
#   SIS_BUILD_DIR        - build output root (e.g. build/)
#   SIS_VIVADO_PROJECT   - project/output name (e.g. sisyphus)

# ============================================================================
# Configuration
# ============================================================================
set root_dir  $env(SIS_FPGA_DIR)
set part      $env(SIS_PART_NUMBER)
set board     $env(SIS_BOARD_PART)
set build_dir $env(SIS_BUILD_DIR)
set proj_name $env(SIS_VIVADO_PROJECT)

# Reconfigurable Partition cell path (from floorplanning.xdc)
# Path is relative to the top-level wrapper (system_top_wrapper)
set rm_cell "system_top_i/mapper_heir/mapper"

# RM names — must match the bd/ subdirectory names and their wrapper module names
set rm_configs {nrom sxrom uxrom}

# ============================================================================
# Directory layout
# ============================================================================
set dir_synth_static  "$build_dir/synth/static"
set dir_bit           "$build_dir/bit"

foreach rm $rm_configs {
    file mkdir "$build_dir/synth/$rm"
    file mkdir "$build_dir/impl/$rm"
}
file mkdir $dir_synth_static $dir_bit

# ============================================================================
# IP repository — must be registered before reading any BD that references
# the custom AXI config IPs (axi_nrom_config, axi_sxrom_config, etc.).
# In non-project mode current_project refers to the implicit in-memory project.
# ============================================================================
create_project -in_memory -part $part

set_property ip_repo_paths [list "$root_dir/src/ip_repo"] [current_project]
update_ip_catalog -rebuild

# ============================================================================
# Helper: read RTL sources
# ============================================================================
proc read_rtl {root_dir} {
    set hdl_files [glob -nocomplain -directory "$root_dir/src/rtl" *.v *.sv *.vhd]
    if {[llength $hdl_files] > 0} {
        read_verilog $hdl_files
    }
}

# Helper: read constraint files
proc read_xdc {root_dir} {
    set xdc_files [glob -nocomplain -directory "$root_dir/constr" *.xdc]
    if {[llength $xdc_files] > 0} {
        read_xdc $xdc_files
    }
}

# Helper: read memory initialization files
proc read_mem_files {root_dir} {
    set mem_files [glob -nocomplain -directory "$root_dir/src/mem" *.mem *.coe]
    if {[llength $mem_files] > 0} {
        foreach f $mem_files { read_mem $f }
    }
}

# ============================================================================
# PHASE 1: OOC synthesis of each reconfigurable module (RM)
#
# Each partial BD (nrom, sxrom, uxrom) is synthesized out-of-context so it
# can be linked into the static design for each DFX configuration.
# ============================================================================
puts "\n=== Phase 1: OOC synthesis of reconfigurable modules ==="

foreach rm $rm_configs {
    puts "  Synthesizing $rm..."

    set bd_file "$root_dir/src/bd/$rm/$rm.bd"
    set dcp_out "$build_dir/synth/$rm/${rm}_synth.dcp"

    read_bd $bd_file
    set_property synth_checkpoint_mode None [get_files $bd_file]
    generate_target synthesis [get_files $bd_file]
    # make_wrapper -files [get_files $bd_file] -top -import

    # start_gui

    # The BD wrapper top name is <bd_name>_bd_wrapper — adjust if different
    set rm_top "${rm}_wrapper"

    synth_design \
        -top $rm_top \
        -part $part \
        -mode out_of_context

    write_checkpoint -force $dcp_out
    close_design

    puts "    Saved: $dcp_out"
}

# ============================================================================
# PHASE 2: Synthesize static region (system_top with RM black-boxed)
#
# Reads the top-level BD, synthesizes the full design, then immediately
# black-boxes the RM cell to produce a static-only synthesis checkpoint.
# The full synthesis is kept for config 1 (default: nrom).
# ============================================================================
puts "\n=== Phase 2: Synthesizing static region ==="

# Read top-level BD and all sources
read_bd "$root_dir/src/bd/system_top/system_top.bd"
set_property synth_checkpoint_mode None [get_files "system_top.bd"]
generate_target all [get_files "system_top.bd"]

# Use pre-generated wrapper (also works with: make_wrapper -files ... -top -import)
read_verilog "$root_dir/src/bd/system_top/hdl/system_top_wrapper.v"

read_rtl $root_dir
read_mem_files $root_dir

# Note: no current_fileset / update_compile_order in non-project mode;
# the top is declared directly in synth_design.
synth_design -top system_top_wrapper -part $part

# Save full synthesis (static + nrom as default config)
write_checkpoint -force "$dir_synth_static/full_synth.dcp"

# Black-box the RM cell to produce the static-only checkpoint
update_design -cell $rm_cell -black_box
write_checkpoint -force "$dir_synth_static/static_blackbox.dcp"

close_design
puts "  Saved: $dir_synth_static/static_blackbox.dcp"

# ============================================================================
# PHASE 3: Implement configuration 1 — static + nrom (default)
#
# Uses the full synthesis checkpoint (static + nrom). After routing:
#   - Write the full/static bitstream (programs the entire device)
#   - Write the partial nrom bitstream (reconfigures only the RM region)
#   - Lock the static placement/routing for use in configs 2 and 3
# ============================================================================
puts "\n=== Phase 3: Implementing config 1 (nrom) ==="

open_checkpoint "$dir_synth_static/static_blackbox.dcp"
read_xdc $root_dir

# Link the nrom RM synthesis into the RP cell
read_checkpoint -cell $rm_cell "$build_dir/synth/nrom/nrom_synth.dcp"

opt_design
place_design
phys_opt_design
route_design

write_checkpoint -force "$build_dir/impl/nrom/routed.dcp"

# Full bitstream (static region + nrom as initial configuration)
write_bitstream -force "$dir_bit/${proj_name}.bit"
puts "  Full bitstream: $dir_bit/${proj_name}.bit"

# Partial bitstream for nrom
write_bitstream -force -cell $rm_cell "$dir_bit/nrom_partial.bit"
puts "  Partial bitstream: $dir_bit/nrom_partial.bit"

# Lock static placement/routing — subsequent configs must not move static logic
update_design -cell $rm_cell -lock_pins
write_checkpoint -force "$build_dir/impl/nrom/static_locked.dcp"

close_design

# ============================================================================
# PHASE 4: Implement configuration 2 — locked static + sxrom
# ============================================================================
puts "\n=== Phase 4: Implementing config 2 (sxrom) ==="

open_checkpoint "$build_dir/impl/nrom/static_locked.dcp"

# Replace the locked RM with a buffer port (black-box placeholder), then link sxrom
update_design -cell $rm_cell -buffer_ports
read_checkpoint -cell $rm_cell "$build_dir/synth/sxrom/sxrom_synth.dcp"

opt_design
place_design
phys_opt_design
route_design

write_checkpoint -force "$build_dir/impl/sxrom/routed.dcp"

write_bitstream -force -cell $rm_cell "$dir_bit/sxrom_partial.bit"
puts "  Partial bitstream: $dir_bit/sxrom_partial.bit"

close_design

# ============================================================================
# PHASE 5: Implement configuration 3 — locked static + uxrom
# ============================================================================
puts "\n=== Phase 5: Implementing config 3 (uxrom) ==="

open_checkpoint "$build_dir/impl/nrom/static_locked.dcp"

update_design -cell $rm_cell -buffer_ports
read_checkpoint -cell $rm_cell "$build_dir/synth/uxrom/uxrom_synth.dcp"

opt_design
place_design
phys_opt_design
route_design

write_checkpoint -force "$build_dir/impl/uxrom/routed.dcp"

write_bitstream -force -cell $rm_cell "$dir_bit/uxrom_partial.bit"
puts "  Partial bitstream: $dir_bit/uxrom_partial.bit"

close_design

# ============================================================================
# PHASE 6: Verify all DFX configurations
#
# pr_verify checks that the static regions of all configurations are identical
# (same placement and routing), which is required for safe partial reconfig.
# ============================================================================
puts "\n=== Phase 6: Verifying DFX configurations ==="

pr_verify \
    -full_check \
    -initial  "$build_dir/impl/nrom/routed.dcp" \
    -additional [list \
        "$build_dir/impl/sxrom/routed.dcp" \
        "$build_dir/impl/uxrom/routed.dcp" \
    ]

# ============================================================================
# PHASE 7: Export XSA
#
# Opens config 1 (nrom) as the base and exports the hardware platform.
# The XSA includes the full bitstream. Partial bitstreams are attached as
# extra data files so the Vitis platform can reference them at runtime.
#
# Note: Vitis / runtime DFX support for loading partial bitstreams uses the
# devcfg driver (Zynq) or FPGA Manager (Zynq UltraScale+). The partial .bit
# files in $dir_bit can be loaded via /dev/xdevcfg or fpgautil at runtime.
# ============================================================================
puts "\n=== Phase 7: Exporting XSA ==="

open_checkpoint "$build_dir/impl/nrom/routed.dcp"

set xsa_out "$build_dir/${proj_name}.xsa"

write_hw_platform \
    -fixed \
    -include_bit \
    -extra_data_files [list \
        "$dir_bit/nrom_partial.bit" \
        "$dir_bit/sxrom_partial.bit" \
        "$dir_bit/uxrom_partial.bit" \
    ] \
    -force \
    $xsa_out

close_design

# ============================================================================
# Summary
# ============================================================================
puts "\n=== Build complete ==="
puts "XSA:             $xsa_out"
puts "Full bitstream:  $dir_bit/${proj_name}.bit"
puts "Partial nrom:    $dir_bit/nrom_partial.bit"
puts "Partial sxrom:   $dir_bit/sxrom_partial.bit"
puts "Partial uxrom:   $dir_bit/uxrom_partial.bit"
