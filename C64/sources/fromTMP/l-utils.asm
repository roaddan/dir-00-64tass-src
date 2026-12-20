;---------------------------------------
; nomprog: l-utils.s
; auteur.: daniel lafrance
; version: 0.1
; date 2021-01-23
;---------------------------------------

;---------------------------------------
; transforme le quartets le moins
; significatif du registre a en son
; equivalent hexadecimal.
;---------------------------------------
nib2hex           ;exemples:   Carry->C
         .block   ; $03 %00000011 $03 0
         php      ;+$90 %10010011 $93 0
         and #$0f ;+$40 %00110011 $33 0
         sed      ;mode decimal
         clc      ; $0a %00001010 $0a 0
         adc #$90 ;+$90 %00000000 $90 1
         adc #$40 ;+$40 %01000001 $41 0
         cld      ;mode binaire
         plp
         rts
         .bend
;---------------------------------------
; decale le contenu du registre A de 4
; bits vers la droite
;---------------------------------------
lsra4bits
         .block
         php
         lsr a
         lsr a
         lsr a
         lsr a
         plp
         rts
         .bend
;---------------------------------------
atohex
         .block
         php
         pha
         pha
         jsr lsra4bits
         jsr nib2hex
         sta a2hexcod+1
         pla
         jsr nib2hex
         sta a2hexcod+2
         pla
         plp
         rts
         .bend
a2hexcol .byte 2    ; pour aputscxy
a2hexpos
a2hexpx  .byte 0    ; pour aputsxy
a2hexpy  .byte 24
a2hexcod .byte "$"  ; pour aputs
         .word $00
         .byte 0    ; 0 ended string

;---------------------------------------
putrahex
         .block
         jsr   push
         jsr   atohex
         #print      a2hexcod
         ;ldx   #<a2hexcod
         ;ldy   #>a2hexcod
         ;jsr   puts
         jsr   pop
         rts
         .bend

;---------------------------------------
putrahexxy
         .block
         jsr   push
         jsr atohex
         #printxy    a2hexpos
         ;ldx #<a2hexpos
         ;ldy #>a2hexpos
         ;jsr putsxy
         jsr   pop
         rts
         .bend

;---------------------------------------
putrahexcxy
         .block
         jsr   push
         jsr   atohex
         #printcxy   a2hexcol
         ;ldx   #<a2hexcol
         ;ldy   #>a2hexcol
         ;jsr   putscxy
         jsr   pop
         rts
         .bend
;------------------------------------

