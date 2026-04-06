# cc65 needs to be avaiable on path, see https://cc65.github.io/
.DEFAULT_GOAL := build

build: test.s nrom.cfg
	rm -rf build 
	mkdir build
	ca65 test.s -o build/test.o
	ld65 build/test.o --config nrom.cfg -o build/test.nes
	echo "//Hardware Cartridge Connector Validation Test PRG ROM" > build/test.mem
	hexdump -v -e '16/1 "%02x " "\n"' -s 16 -n 16KiB build/test.nes >> build/test.mem

.PHONY: clean
clean:
	rm -rf build
