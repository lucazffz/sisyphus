avrciczz.asm - source code
avrciczz.elf - binary + fuse bits settings
avrciczz.hex - binary only.

SUT_CKSEL fuse should be set to "ext clock + 0ms" in case if avrciczz.hex was used, avrciczz.elf already contains this setting
Push the reset 4-8 times after than system region was changed, or if cic used at first time
chip pinout inside of avrciczz.asm file


How to program ATtiny13a microcontroller:
Setup breadboard and connect the pins with an Arduino.

Connection	Arduino Pin	    ATtiny13A Pin
Reset	    Pin 10	        Pin 1 (RESET)
MOSI	    Pin 11	        Pin 5 (MOSI)
MISO	    Pin 12	        Pin 6 (MISO)
SCK	    Pin 13	        Pin 7 (SCK)
VCC	    +5V	           Pin 8 (VCC)
GND	    GND	           Pin 4 (GND)

                      ATtiny13A
                      ,---_---.
                   nc |1     8| VCC 
         (NES-71) clk |2     7| rst (NES-70)
                  led |3     6| din (NES-34)
                  GND |4     5| dout(NES-35)
                      `-------'
led 0: normal state
led 1: cic trying to change region
SUT_CKSEL fuse should be set to "ext clock + 0ms"

Configure Arduino as isp(In system programmer):
 1. Open Ardunio IDE, Tools->Board->Arduino Uno
 2. Tool->Port->Ardunio Uno
 3. File->Examples->Arduni ISP
 4. Type #define USE_OLD_STYLE_WIRING under #define PROG_FLICKER true
 5. Press Upload
 6. File->Prefrences Additional Boards Manager URLs: https://mcudude.github.io/MicroCore/package_MCUdude_MicroCore_index.json   

Install MicroCore and connect
 1. Tool->Board->Board->Board Managers->MicroCore->Install
 2. Tool->Board->MicroCore->ATtiny13
 3. Tool->BOD->BOD 2.7
 4. Tool->Clock-> 1.2 MHz internal osc.
 5. Tool->Programmer->Ardunio as ISP
 6. Tool->Burn Bootloader

Flash your program to ATtiny13a
 1. Normal C program just press Upload
 2. Flash .hex program must use external program such as avrdude
 3. 
    # Flash the HEX file
    avrdude -p t13a -c arduino_as_isp -P /dev/ttyACM0 -U flash:w:avrciczz.hex:i
 4.
    # Set the fuse values OBS!! Setting lfuse:0x70 uses external clock source, so may appear bricked, will only work on NES.
    avrdude -p t13a -c arduino_as_isp -P /dev/ttyACM0 -U hfuse:w:0xFB:m -U lfuse:w:0x70:m
 5. 
    # Check Fuse settings
    avrdude -p t13a -c arduino_as_isp -P /dev/ttyACM0 -v
    avrdude -p t13a -c arduino_as_isp -P /dev/ttyACM0 -U hfuse:r:read_hfuse.hex:i
    avrdude -p t13a -c arduino_as_isp -P /dev/ttyACM0 -U lfuse:r:read_lfuse.hex:i