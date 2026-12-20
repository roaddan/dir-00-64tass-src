;------------------------------------------------------------------------------
; fichier.: libtest.asm
; auteur..: daniel lafrance
; creation: 20261220
;------------------------------------------------------------------------------
; programme qui contient toute la structure de base des applications ecrites 
; en tmp directement sur le commodore.
;------------------------------------------------------------------------------
               .include    "c-kernal.asm"
               .include    "c-vicii.asm"
               .include    "c-utils.asm"
               .include    "m-utils.asm"
               .include    "l-bashead.asm"
               .include    "l-utils.asm"
               .include    "l-stdio.asm"
               .include    "l-stdlib.asm"
               .include    "l-stack.asm"
;------------------------------------------------------------------------------
; routine principale
;------------------------------------------------------------------------------
main
               .block      
               php
               pha
               jsr   scrinit        ; prepare l'ecran
loop           lda   #$00           ; chrg caractere
               jsr   putch          ; l'affiche
               jsr   push
               jsr   pushall
               inc   loop+1
               inc   cxystr
               lda   cxystr
               and   #$0f
               sta   cxystr
               inc   cxystr+2
               lda   cxystr+2
               cmp   #25
               bmi   inscreen
               lda   #$00
               sta   cxystr+2
inscreen       #print      str
;               #printxy    xystr
;               #printcxy   cxystr
;               ldx   #<cxystr
;               ldy   #>cxystr
;               jsr   putscxy
               jsr   popall
               jsr   pop
chkstp         jsr   kstop
               beq   out
               #movmem  $0400,$0400+(40*11),$0400+(40*12)
;               jmp   loop
out            ;jsr   scrinit
               ;jsr   cls
               pla
               plp
               rts
               .bend

; variables
;============= 
cxystr         .byte 5
xystr          .byte 3,10
str            .null "* vic-ii burn-test *"
count          .byte $00

; fin du programme
;===================================