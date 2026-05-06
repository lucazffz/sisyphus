; Blinks LED at ~2.19 second intervals:
;   $55 -> led, wait ~2.19s, $AA -> led, wait ~2.19s, repeat
;
; Delay math (PAL 1.662607 MHz):
;   innermost loop (count=10, 10 iters): 2 + 9*5 + 4              =       51 cycles
;   middle loop    (Y=255, 255 iters):   2 + 254*56 + 55          =   14,281 cycles
;   outer loop     (X=255, 255 iters):   2 + 254*14286 + 14285    = 3,642,931 cycles (~2.19s)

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
    sta led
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
