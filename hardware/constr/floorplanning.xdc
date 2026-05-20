create_pblock pblock_mapper
add_cells_to_pblock [get_pblocks pblock_mapper] [get_cells -quiet [list system_top_i/mapper_heir/mapper]]
resize_pblock [get_pblocks pblock_mapper] -add {SLICE_X92Y50:SLICE_X101Y99 \
                                                DSP48_X3Y20:DSP48_X3Y39 \
}
set_property RESET_AFTER_RECONFIG true [get_pblocks pblock_mapper]
set_property IS_SOFT FALSE [get_pblocks pblock_mapper]
set_property SNAPPING_MODE ON [get_pblocks pblock_mapper]






