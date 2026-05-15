create_pblock pblock_mapper
add_cells_to_pblock [get_pblocks pblock_mapper] [get_cells -quiet [list system_top_i/mapper_heir/mapper]]
resize_pblock [get_pblocks pblock_mapper] -add {SLICE_X90Y50:SLICE_X113Y149 \
                                                DSP48_X3Y20:DSP48_X4Y59 \
                                                RAMB18_X5Y20:RAMB18_X5Y59 \
                                                RAMB36_X5Y10:RAMB36_X5Y29 \
}

set_property IS_SOFT FALSE [get_pblocks pblock_mapper]
set_property RESET_AFTER_RECONFIG TRUE [get_pblocks pblock_mapper]
set_property SNAPPING_MODE ON [get_pblocks pblock_mapper]
set_property CONTAIN_ROUTING TRUE [get_pblocks pblock_mapper]
set_property EXCLUDE_PLACEMENT TRUE [get_pblocks pblock_mapper]


