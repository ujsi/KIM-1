; Program.: KIM-1 Display Codes
; Revision: 1.0
; Date....: May 2024
; Author..: Udo Juerss
;--------------------------------------------------------------------
;                __________
;                ----------
;              ||    B0    ||
;          B5  ||          || B1
;              ||          ||
;                __________
;                ----------
;              ||    B6    ||
;           B4 ||          || B2
;              ||          ||
;                __________
;                ----------
;                    B3  
;--------------------------------------------------------------------

B0		.equ	$01
B1		.equ	$02
B2		.equ	$04
B3		.equ	$08
B4		.equ	$10
B5		.equ	$20
B6		.equ	$40
B7		.equ	$80

; Display codes
CHR_SPC		.equ 0
CHR_0		.equ B0 + B1 + B2 + B3 + B4 + B5
CHR_1       	.equ B1 + B2 + B7
CHR_2   	.equ B0 + B1 + B6 + B4 + B3
CHR_3		.equ B0 + B1 + B6 + B2 + B3
CHR_4		.equ B5 + B6 + B1 + B2
CHR_5		.equ B0 + B5 + B6 + B2 + B3
CHR_6		.equ B0 + B5 + B6 + B2 + B3 + B4
CHR_7		.equ B0 + B1 + B2
CHR_8		.equ B0 + B1 + B2 + B3 + B4 + B5 + B6
CHR_9		.equ B0 + B1 + B2 + B5 + B6
CHR_A		.equ B0 + B1 + B2 + B4 + B5 + B6
CHR_BL		.equ B2 + B3 + B4 + B5 + B6
CHR_C		.equ B0 + B3 + B4 + B5
CHR_DL		.equ B1 + B2 + B3 + B4 + B6
CHR_E		.equ B0 + B3 + B4 + B5 + B6
CHR_F		.equ B0 + B4 + B5 + B6
CHR_GL		.equ CHR_9
CHR_H		.equ B1 + B2 + B4 + B5 + B6
CHR_HL		.equ B5 + B4 + B6 + B2
CHR_I		.equ B5 + B4
CHR_J		.equ B1 + B2 + B3 + B4
CHR_L		.equ B5 + B4 + B3
CHR_NL		.equ B4 + B6 + B2
CHR_O		.equ CHR_0
CHR_OL		.equ B2 + B3 + B4 + B6
CHR_P		.equ B0 + B1 + B4 + B5 + B6
CHR_RL		.equ B4 + B6
CHR_S		.equ CHR_5
CHR_T		.equ CHR_7
CHR_U		.equ B1 + B2 + B3 + B4 + B5
CHR_UL		.equ B2 + B3 + B4
CHR_US		.equ B3
CHR_MINUS	.equ B6
