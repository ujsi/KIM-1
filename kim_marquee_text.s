; Program..: KIM-1 Marquee Text
; Revision.: 1.0
; Date.....: May 2024
; Author...: Udo Juerss
; Assembler: win2c64.exe

DRA		.equ	$1740	; 6530 Data Register A
DDRA		.equ 	$1741	; 6530 Data Direction Register A
DRB		.equ 	$1742	; 6530 Data Register B
DDRB		.equ 	$1743	; 6530 Data Direction Register B

ZP_CHAR		.equ	$A0	; Character index
ZP_YREP		.equ	$A1	; Display repeat counter

		.include	"kim_disp_codes.inc"

		.org $0200

START		lda #$7F	; Load output mask %01111111 
		sta DDRA	; Store mask in A Data Direction Register
		lda #$3F	; Load output mask %00111111
		sta DDRB	; Store mask in B Data Direction Register

RESET		lda #$FF	; Start of first char - will get 0 at INC_CHAR
		sta ZP_CHAR	; Store the character index
		sta ZP_YREP	; Number of display loops with the same characters

INC_CHAR	inc ZP_CHAR	; Increment character index
		ldx ZP_CHAR	; Load X as actual character index

RES_DIGIT	ldy #$09	; Set digit index to first digit
		ldx ZP_CHAR	; Reset character index to actual start position

NEXT_CHAR	lda STRING,x	; Load character
                cmp #$FF	; Check for end of text marker
                beq RESET	; Jump to reset if equal

STORE_LOOP	pha		; Save A
		lda #$00	; 
		sta DRA		; Clear all segments first
		pla		; Restore A
		sty DRB		; Store digit index
		sta DRA		; Store character for actual digit
		txa		; Save X for a delay loop
		ldx #$B0	; Load the delay value

CHAR_DEL	dex		; X - 1
		bne CHAR_DEL	; Decrement X if not zero
		tax		; Restore X
		inx		; X + 1, point to next character
		iny		; 
		iny		; Digit index Y + 2 for next digit
		cpy #$15	; Last digit stored?
		beq RES_DIGIT	; Reset digit-index Y, set character-index X
		dec ZP_YREP	; Decrement digit repetition counter 
		beq INC_CHAR	; Increment character pointer if zero
		jmp NEXT_CHAR	; Next character

STRING		.byte CHR_SPC
		.byte CHR_SPC
		.byte CHR_SPC
		.byte CHR_SPC
		.byte CHR_SPC
		.byte CHR_SPC
		.byte CHR_H
		.byte CHR_E
		.byte CHR_L
		.byte CHR_L
		.byte CHR_O
		.byte CHR_SPC
		.byte CHR_SPC
		.byte CHR_SPC
		.byte CHR_6
		.byte CHR_5	
		.byte CHR_0	
		.byte CHR_2	
		.byte CHR_SPC
		.byte CHR_C
		.byte CHR_P
		.byte CHR_U
		.byte CHR_SPC
		.byte CHR_SPC
		.byte CHR_SPC
		.byte CHR_SPC
		.byte CHR_SPC
		.byte CHR_SPC
		.byte CHR_2
		.byte CHR_4
		.byte CHR_0
		.byte CHR_5
		.byte CHR_SPC
		.byte CHR_U
		.byte CHR_J
		.byte CHR_SPC
		.byte CHR_SPC
		.byte CHR_SPC
		.byte CHR_SPC
		.byte CHR_SPC
		.byte CHR_SPC
		.byte $FF	; End of text marker
