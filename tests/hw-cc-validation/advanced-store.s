; Blinks LED at ~0.5 second intervals:
;   $55 -> led, wait ~0.5s, $AA -> led, wait ~0.5s, repeat
;
; Delay math (PAL 1.662607 MHz):
;   inner loop (Y=0, 256 iters):    256*2 + 255*3 + 2          =   1,279 cycles
;   middle loop (X=216, 216 iters): 2 + 215*1286 + 1285        = 277,777 cycles
;   outer loop (3 iters, zero page): 5 + 2*277,785 + 277,784   = 833,359 cycles (~0.501s)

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

.segment "DATA"
led:
    .byte $aa

.segment "TEXT"
start_address:
    ldx #$ff
    txs                  ; initialize stack pointer
    lda #$55             ; initial LED value
loop:
    lda led
    eor #$ff             ; toggle: $55 <-> $AA
    sta led
    jsr delay
    jmp loop

delay:
    ldx #255
delay_inner:
    ldy #255
delay_inner_inner:
    lda #10
delay_inner_inner_inner:
    sbc #1
    bne delay_inner_inner_inner
    dey
    bne delay_inner_inner
    dex
    bne delay_inner
    rts
