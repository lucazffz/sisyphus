; Deisnged for a modified version of NROM using 16 KiB of writable PRG ROM
;
; The program will write $01 to $8000 which is meant to be displayed
; using an led to verify that the program executed properly
.segment "HEADER"
    .byte "NES", $1a     ; identification
    .byte $01            ; 16 KiB PRG ROM
    .byte $00            ; 8 KiB CHR ROM
    .byte $01, $01       ; Mapper 0, horizontal mirroring
    .res 8

.segment "VECTORS"
    .word $ffff          ; $FFFA - unused
    .word start_address  ; $FFFC - CPU jumps here on Reset
    .word $ffff          ; $FFFE - unused

.segment "CODE"
start_address:
    lda #$1              ; op: A9, bytes: 2, cycles: 2
    sta led              ; op: 8D, bytes: 3, cycles: 4
    bvc start_address    ; op: 50, bytes: 2, cycles: 3

.segment "DATA"
led:
    .byte $fe



