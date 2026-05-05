; NMI/reset stress test with PPU bus noise:
;   init: CIRAM ($2000-$27FF) filled with sequential values; NMI enabled
;   A button: activates noise mode — hammers PPU registers each NMI, enables rendering
;   B button: deactivates noise mode — disables rendering
;   NMI: toggles LED every 12 frames; reads controller; if noise on, writes
;        alternating $FF/$00 to $2001/$2003/$2005/$2006 (255 iterations, 3060 writes)
;        to stress address/data buses and verify no glitch writes $2000 bit 7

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
    .word nmi            ; $FFFA - nmi handler
    .word start_address  ; $FFFC - reset vector
    .word $ffff          ; $FFFE - unused

.segment "DATA"
led:
    .byte $01

.segment "ZEROPAGE"
led_cnt:
    .res 1
enable_noise:
    .res 1

.segment "TEXT"
start_address:
    ; wait for PPU warmup: poll PPUSTATUS ($2002) until vblank (bit 7)
ppu_vwait1:
    bit $2002
    bpl ppu_vwait1

    ; PPU: enable NMI, disable rendering, VRAM address increment = +1
    lda #$80
    sta $2000
    lda #$00
    sta $2001

    ; initialize CIRAM ($2000-$27FF, 2KB)
    lda #$20
    sta $2006
    lda #$00
    sta $2006
    ldy #$08
init_ciram_outer:
    ldx #$00
init_ciram_inner:
    stx $2007
    inx
    bne init_ciram_inner
    dey
    bne init_ciram_outer

    ldx #$ff
    txs                  ; initialize stack pointer

    lda #$55             ; initial LED value
    lda #12              ; initialize led counter
    sta led_cnt
    lda #0
    sta enable_noise
halt:
    jmp halt

nmi:
    dec led_cnt
    bne skip_led
    lda #12
    sta led_cnt
    lda led
    eor #$ff             ; toggle: $55 <-> $AA
    sta led
skip_led:
    ; strobe controller 1 to latch button state
    lda #$01
    sta $4016
    lda #$00
    sta $4016
    ; read A (first bit) — activates enable_noise
    lda $4016
    and #$01
    beq check_b
    lda #$01
    sta enable_noise
    jmp skip_toggle
    ; read B (second bit) — deactivates enable_noise
check_b:
    lda $4016
    and #$01
    beq skip_toggle
    lda #$00
    sta enable_noise
    lda #$80             ; enable nmi 
    sta $2000
skip_toggle:
    lda enable_noise

    ; enable or disable rendering based on enable_noise
    bne set_rendering_on
    lda #$00
    sta $2001           ; rendering off
    jmp skip_noise
set_rendering_on:
    lda #$08
    sta $2001           ; rendering on

    ; hammer PPU registers with alternating $FF/$00 to maximize address/data
    ; bus transitions — verifies no glitch accidentally writes $2000 bit 7
    ldx #$ff
noise_loop:
    lda #$ff
    sta $2001           ; PPUMASK
    sta $2003           ; OAMADDR
    sta $2005           ; PPUSCROLL X
    sta $2005           ; PPUSCROLL Y
    sta $2006           ; PPUADDR hi
    sta $2006           ; PPUADDR lo
    lda #$00
    sta $2001
    sta $2003
    sta $2005
    sta $2005
    sta $2006
    sta $2006
    dex
    bne noise_loop

skip_noise:
    rti







