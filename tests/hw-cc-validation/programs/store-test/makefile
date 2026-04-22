# cc65 needs to be avaiable on path, see https://cc65.github.io/
# vivado needs to be available on path
.DEFAULT_GOAL := all

rom_build_dir := build

simple_test_name := simple-store
advanced_test_name := advanced-store

color_test_name := color_test
color_test_path := ${color_test_dir}/${color_test_name}

all: ${simple_test_name}.s ${advanced_test_name}.s  nrom.cfg
	@rm -rf ${rom_build_dir}
	@mkdir ${rom_build_dir}

# create ROM binary
	ca65 ${simple_test_name}.s -o ${rom_build_dir}/${simple_test_name}.o
	ld65 ${rom_build_dir}/${simple_test_name}.o --config nrom.cfg -o ${rom_build_dir}/${simple_test_name}.nes

	ca65 ${advanced_test_name}.s -o ${rom_build_dir}/${advanced_test_name}.o
	ld65 ${rom_build_dir}/${advanced_test_name}.o --config nrom.cfg -o ${rom_build_dir}/${advanced_test_name}.nes
# create memory file for use in HW design
	echo "//Hardware Cartridge Connector Validation Test ${simple_test_name} PRG ROM" > ${rom_build_dir}/${simple_test_name}-prg.mem
	hexdump -v -e '16/1 "%02x " "\n"' -s 16 -n 16KiB ${rom_build_dir}/${simple_test_name}.nes >> ${rom_build_dir}/${simple_test_name}-prg.mem

	echo "//Hardware Cartridge Connector Validation Test ${advanced_test_name} PRG ROM" > ${rom_build_dir}/${advanced_test_name}-prg.mem
	hexdump -v -e '16/1 "%02x " "\n"' -s 16 -n 16KiB ${rom_build_dir}/${advanced_test_name}.nes >> ${rom_build_dir}/${advanced_test_name}-prg.mem

.PHONY: clean
clean:
	@rm -rf ${rom_build_dir}
