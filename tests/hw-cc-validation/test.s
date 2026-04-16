; This test is meant to verify that the CPU related signals are properly
; propagated to and from the cartridge. For Sisyphus, this means that the
; Zedboard correctly categorizes each signal's logic level. This is perhpas
; easiest measured by using the Vivado Integrated Logic Analyzer.
;
; A modified version of NROM with 16 KiB of writable PRG ROM
; (address $8000 to $3FFF) is meant to be used.
; The iNES header is directly included in the binary.
;
; The test program will write $55 (01010101) to $8008 and then loop back.
; $8008, which is initialized to $aa (b10101010), is meant to
; be connected to 8 leds. The leds will all toggle if the test is successful.
;
; The values of relevant CPU signals are shown below cycle by cycle. However,
; note that R/W and ADDR only are guaranteed to be stable while M2 is high
; and DATA only is guaranteed to be stable on the negative edge of M2.
;
; program execution cycle by cycle:
; - 1..7: reset sequence
; - 8..9: LDA #$55
;   -  8: R/W = 1, ROMSEL = 0, DATA = $A9, ADDR = $8000    [Opcode]
;   -  9: R/W = 1, ROMSEL = 0, DATA = $55, ADDR = $8001    [Operand]
; - 10..13: STA $8007 (led)
;   - 10: R/W = 1, ROMSEL = 0, DATA = $8D, ADDR = $8002    [Opcode]
;   - 11: R/W = 1, ROMSEL = 0, DATA = $08, ADDR = $8003    [Addr low]
;   - 12: R/W = 1, ROMSEL = 0, DATA = $80, ADDR = $8004    [Addr high]
;   - 13: R/W = 0, ROMSEL = 0, DATA = $55, ADDR = $8008    [Write]
; - 14..16: JMP $8000 (start_address)
;   - 14: R/W = 1, ROMSEL = 0, DATA = $4C, ADDR = $8005    [Opcode]
;   - 15: R/W = 1, ROMSEL = 0, DATA = $00, ADDR = $8006    [Addr low]
;   - 16: R/W = 1, ROMSEL = 0, DATA = $80, ADDR = $8007    [Addr high]
.segment "HEADER"
    .byte "NES", $1a     ; identification
    .byte $01            ; 16 KiB PRG ROM
    .byte $00            ; 0 KiB CHR ROM
    .byte $01, $01       ; Mapper 0, horizontal mirroring
    .res 8

.segment "VECTORS"
    .word $ffff          ; $FFFA - unused
    .word start_address  ; $FFFC - reset vector
    .word $ffff          ; $FFFE - unused

.segment "TEXT"
start_address:
    lda #$55             ; op: A9, bytes: 2, cycles: 2
    sta led              ; op: 8D, bytes: 3, cycles: 4
    jmp start_address    ; op: 4C, bytes: 3, cycles: 3

.segment "DATA"
led:
    .byte $aa



