; NMI/reset stress test with PPU bus noise:
;   init: CIRAM ($2000-$27FF) filled with sequential values; NMI enabled
;   Right dpad: enables rendering (enable_noise_bg=1)
;   Left dpad:  disables rendering (enable_noise_bg=0)
;   Up dpad:    activates reg hammering (enable_noise_regs=1)
;   Down dpad:  deactivates reg hammering (enable_noise_regs=0)
;   NMI: toggles LED upper bits every 25 frames; bit 0 = enable_noise_bg,
;        bit 1 = enable_noise_regs; if noise_regs on, writes alternating
;        $FF/$00 to $2003/$2005/$2006 (255 iterations)
;        to stress address/data buses and verify no glitch writes $2000 bit 7

LED_CNT_VAL = 25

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
    .word reset          ; $FFFC - reset handler
    .word irq            ; $FFFE - irq handler

.segment "ZEROPAGE"
led_cnt:            .res 1
enable_noise_bg:    .res 1
enable_noise_regs:  .res 1
gamepad:            .res 1

; PRG ROM
.segment "DATA"
led:                .byte $e0

; PRG ROM
.segment "TEXT"
start_address:
    lda #$1c             ; initial LED value
    sta led
    lda #LED_CNT_VAL     ; initialize led counter
    sta led_cnt
    lda #0               ; initialize enable noise
    sta enable_noise_bg
    sta enable_noise_regs

    ; PPUCTRL enable NMI
    lda #$80
    sta $2000

    ; initialize CIRAM ($2000-$27FF, 2KB)
    lda #$20
    sta $2006
    lda #$00
    sta $2006
    ldy #$08
    @loop_outer:
        ldx #$00
        @loop_inner:
            stx $2007
            inx
            bne @loop_inner
        dey
        bne @loop_outer
halt:
    jmp halt

gamepad_poll:
    lda #1
    sta $4016
    lda #0
    sta $4016
    ldx #8
    :
	pha
	lda $4016
	and #%00000011
	cmp #%00000001
	pla
	ror
	dex
	bne :-
    sta gamepad
    lda gamepad
    rts

nmi:
    dec led_cnt
    bne :+
        lda #LED_CNT_VAL
        sta led_cnt
        lda led
        eor #$fc             ; toggle upper bits
        sta led
    :
    jsr gamepad_poll
    ; gamepad bit layout: 7=Right 6=Left 5=Down 4=Up 3=Start 2=Select 1=B 0=A
    lda gamepad
    and #$40
    beq :+
        lda #$00
        sta enable_noise_bg
    :
    lda gamepad
    and #$80
    beq :+
        lda #$01
        sta enable_noise_bg
    :
    lda gamepad
    and #$20
    beq :+
        lda #$00
        sta enable_noise_regs
    :
    lda gamepad
    and #$10
    beq :+
        lda #$01
        sta enable_noise_regs
    :
    ; update LED lower bits: bit 0 = enable_noise_bg, bit 1 = enable_noise_regs
    lda led
    and #$fc
    ora enable_noise_bg
    sta led
    lda enable_noise_regs
    asl a
    ora led
    sta led
    ; enable or disable rendering based on enable_noise_bg
    lda enable_noise_bg
    asl
    asl
    asl
    sta $2001
    ; hammer PPU registers if enable_noise_regs set
    lda enable_noise_regs
    bne :+
        rti
    :
    ; hammer PPU registers with alternating $FF/$00 to maximize address/data
    ; bus transitions — verifies no glitch accidentally writes $2000 bit 7
    ldx #$ff
    @loop:
        lda #$ff
        sta $2003           ; OAMADDR
        sta $2005           ; PPUSCROLL X
        sta $2005           ; PPUSCROLL Y
        sta $2006           ; PPUADDR hi
        sta $2006           ; PPUADDR lo
        lda #$00
        sta $2003
        sta $2005
        sta $2005
        sta $2006
        sta $2006
        dex
        bne @loop
    rti

irq:
    rti

reset:
    sei
    cld
    ldx $ff
    txs

    ; clear PPU regs
    ldx #$00
    stx $2000
    stx $2001
    ; wait for PPU warmup
    :
        bit $2002
        bpl :-
    jmp start_address
