# bitstream versioning
# bump this number on static design changes (IP, floorplan, etc)
# can constraints.xdcbe used to verify compatibility when loading partial bitstreams via PCAP/ICAP
set_property BITSTREAM.CONFIG.USERID "0x00000001" [current_design]