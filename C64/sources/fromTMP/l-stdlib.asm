;---------------------------------------
; fichier.: l-stdlib.s
; auteur..: daniel lafrance
; creation: 20261121
;---------------------------------------

;---------------------------------------
; Macro qui prepare les variables pour
; la copie du contenu memoire.
;---------------------------------------
movmem   .macro
         php
         pha
         lda #<\1
         sta adr1
         lda #>\1
         sta adr1+1
         lda #<\2
         sta adr2
         lda #>\2
         sta adr2+1
         lda #<\3
         sta adr3
         lda #>\3
         sta adr3+1         
         jsr memmov
         pla
         plp
         .endm

;---------------------------------------
; deplace la memoire de adr1 a adr2
; vers adr3.
; adr1, adr2 et adr3 sont des variables
; definies dans c-utils.s.
;---------------------------------------
memmov
         .block
         jsr   pushall
         lda   adr1
         sta   zp1
         lda   adr1+1
         sta   zp1+1
         lda   adr3
         sta   zp2
         lda   adr3+1
         sta   zp2+1
         ldy   #$00
next     jsr   iszp1adr2
         beq   out
         lda   (zp1),y
         ;eor   #$80       ; inverse
         sta   (zp2),y
         jsr   inczp1
         jsr   inczp2
         jmp   next
out      jsr   popall
         rts
         .bend

;---------------------------------------
; retourne z=1 si zpage1 = adr2
;---------------------------------------
iszp1adr2
         .block
         lda   $fb
         ;jsr   putrahexcxy
         cmp   adr2
         bne   out
         lda   $fc
         cmp   adr2+1
out      rts
         .bend

