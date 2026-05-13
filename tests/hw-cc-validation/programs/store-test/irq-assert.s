; IRQ assert test:
;   reset: CIRAM ($2000-$27FF) zero initialized; NMI enabled
;   Right dpad: enables rendering (enable_noise_bg=1)
;   Left dpad:  disables rendering (enable_noise_bg=0)
;   NMI: toggles LED bits 6-2 every 25 frames; bit 7 = init done (set at halt),
;        bit 0 = enable_noise_bg
;   IRQ: checks B flag in stacked status register;
;        B=1 (BRK/software): LED = $AA; B=0 (hardware IRQ): LED = $55

LED_CNT_VAL = 25

.segment "HEADER"
    .byte "NES", $1a     ; identification
    .byte $01            ; 16 KiB PRG ROM
    .byte $01            ; 8 KiB CHR ROM
    .byte $01, $01       ; Mapper 0, horizontal mirroring
    .res 8

; CHR ROM
.segment "TILES"
.incbin "zero.chr"

.segment "VECTORS"
    .word nmi            ; $FFFA - nmi handler
    .word reset          ; $FFFC - reset handler
    .word irq            ; $FFFE - irq handler

.segment "ZEROPAGE"
led_cnt:            .res 1
enable_noise_bg:    .res 1
gamepad:            .res 1
gamepad_last:       .res 1

; PRG ROM
.segment "LED"
led:                .byte $60

.macro PPU_LATCH_ADDR addr
	lda $2002
	lda #>addr
	sta $2006
	lda #<addr
	sta $2006
.endmacro

; PRG ROM
.segment "TEXT"
palette:
.byte $00,$21,$2D,$30

start_address:
    ; NOTE: CPU RAM and CIRAM are zero initialized, done in reset handler
    lda #$18
    sta led
    lda #LED_CNT_VAL
    sta led_cnt

    ; initialize default palettes
    PPU_LATCH_ADDR $3F00
    ldy #8
    :
        ldx #0
	:
	    lda palette, X
	    sta $2007
	    inx
	    cpx #4
	    bcc :-
	dey
	bne :--

    ; enable NMI
    lda #$80
    sta $2000

    lda led
    ora #$80             ; set MSB: init complete
    sta led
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
        eor #$78             ; toggle bits 6-3
        sta led
    :
    jsr gamepad_poll
    ; gamepad bit layout: 7=Right 6=Left 5=Down 4=Up 3=Start 2=Select 1=B 0=A
    cmp gamepad_last
    beq @gamepad_done
        sta gamepad_last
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
    @gamepad_done:
    ; update LED bit 0 = enable_noise_bg
    lda led
    and #$fe
    ora enable_noise_bg
    sta led
    ; enable or disable rendering based on enable_noise_bg
    lda enable_noise_bg
    asl
    asl
    asl
    sta $2001
    rti

irq:
    ; pha
    ; txa
    ; pha
    ; tsx
    ; lda $0103, x
    pla
    and #$10             ; check B flag (bit 4)
    beq @hw_irq
    ; BRK / software interrupt: B=1
    lda #$AA
    sta led
    jmp @irq_done
@hw_irq:
    ; hardware IRQ: B=0
    lda #$55
    sta led
@irq_done:
    ; pla
    ; tax
    ; pla
    lda #0
    sta $2000
    jmp halt

reset:
    sei
    cld
    ldx #$ff
    txs
    ; clear PPU regs and led
    lda #$4
    sta $4017
    ldx #$00
    stx led
    stx $2000
    stx $2001
    stx $4010
    bit $2002
    ; wait for PPU warmup
    :
        bit $2002
        bpl :-
    ; zero initialize internal CPU RAM
    lda #$00
    tax
    :
	sta $0000, X
	sta $0100, X
	sta $0200, X
	sta $0300, X
	sta $0400, X
	sta $0500, X
	sta $0600, X
	sta $0700, X
	inx
	bne :-
    ; wait for PPU warmup
    :
	bit $2002
	bpl :-
    ; zero initialize CIRAM ($2000-$27FF, 2KB)
    PPU_LATCH_ADDR $2000
    lda #$00
    ldy #8
    :
	ldx #$00
	:
	    sta $2007
	    inx
	    bne :-
	dey
	bne :--
    jmp start_address
