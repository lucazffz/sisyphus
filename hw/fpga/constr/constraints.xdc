# bitstream versioning
# bump this number on static design changes (IP, floorplan, etc)
# can be used to verify compatibility when loading partial bitstreams via PCAP/ICAP
set_property BITSTREAM.CONFIG.USERID 32'h00000001 [current_design]

set_property HD.RECONFIGURABLE true [get_cells system_top_i/mapper_heir/mapper]


