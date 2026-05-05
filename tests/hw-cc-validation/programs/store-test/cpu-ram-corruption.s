; Zero page integrity check + CIRAM pseudo-random init test:
;   init: zero page $01-$FF filled with $CD, $00 used as led-tmp
;         PPU initialized; CIRAM ($2000-$27FF) filled with LFSR pseudo-random values
;   each loop: verify $01-$FF still $CD; if corrupt, set led=$FF and halt
;             increment led_tmp
;
; LFSR: 8-bit Galois LFSR, polynomial $B8 (taps 7,5,4,3), period 255
; CIRAM: 2048 bytes written once at init via PPU $2006/$2007

.segment "HEADER"
    .byte "NES", $1a     ; identification
    .byte $01            ; 16 KiB PRG ROM
    .byte $01            ; 8 KiB CHR ROM
    .byte $01, $01       ; Mapper 0, horizontal mirroring
    .res 8

; CHR ROM
.segment "TILES"
.incbin "rnd.chr"

.segment "VECTORS"
    .word $ffff          ; $FFFA - unused
    .word start_address  ; $FFFC - reset vector
    .word $ffff          ; $FFFE - unused


.segment "DATA"
led:
    .byte $aa

.segment "ZEROPAGE"
led_tmp:
    .res 1
lfsr:
    .res 1

.segment "TEXT"
start_address:
    ldx #$ff
    txs                  ; initialize stack pointer

    ; PPU: disable NMI, enable rendering, VRAM address increment = +1
    lda #$00
    sta $2000
    lda #$08
    sta $2001

    ; wait for PPU warmup: poll PPUSTATUS ($2002) until vblank (bit 7)
ppu_vwait1:
    bit $2002
    bpl ppu_vwait1

    ; seed LFSR (must be non-zero)
    lda #$a5
    sta lfsr

    ; initialize CIRAM ($2000-$27FF, 2KB) with pseudo-random values
    lda #$20
    sta $2006
    lda #$00
    sta $2006
    ldy #$08
init_ciram_outer:
    ldx #$00
init_ciram_inner:
    lda lfsr            ; Galois LFSR: shift right, XOR $B8 if bit 0 was set
    lsr a
    bcc lfsr_skip
    eor #$b8
lfsr_skip:
    sta lfsr
    sta $2007
    inx
    bne init_ciram_inner
    dey
    bne init_ciram_outer

    ; initialize zero page $01-$FF to $CD (skip $00 = led-tmp)
    lda #$cd
init_zp:
    sta $00,x
    dex
    bne init_zp

    lda #$55             ; initial LED value
    sta led
    sta led_tmp
loop:
    ; verify zero page $01-$FF still contains $CD
    ldx #$ff
check_zp:
    lda $00,x
    cmp #$cd
    bne zp_corrupt
    dex
    bne check_zp

    lda led_tmp
    adc #$1
    sta led_tmp
    jmp loop

zp_corrupt:
    lda #$ff
    sta led
    lda #$00
    sta $2000 ; disable background
halt:
    jmp halt
