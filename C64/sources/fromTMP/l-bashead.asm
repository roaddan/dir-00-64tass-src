;---------------------------------------
; fichier.: l-bashead.s
; auteur..: daniel lafrance
; creation: 20261121
;---------------------------------------
;---------------------------------------
; demarrage basic
;=================
         *= $0801

bcmd0    .word bcmd1  ; cmd suivante
         .word $01    ; no. de ligne
         .byte $9e    ; Token de sys
         .text " 2062"; adresse $080e
         .byte eot    ; fin du texte
bcmd1    .word eot    ; fin prog basic
         jmp main







