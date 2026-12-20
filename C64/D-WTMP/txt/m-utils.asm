;---------------------------------------
; fichier.: m-utils.s
; auteur..: daniel lafrance
; creation: 20261218
;---------------------------------------
; macro pour simplifier l'utilisation
; des librairies de mon code
;---------------------------------------
; Macro pour le fichier l-utils.s
;---------------------------------------
printcxy .macro
         ldx #<\1
         ldy #>\1
         jsr putscxy
         .endm

printxy  .macro
         ldx #<\1
         ldy #>\1
         jsr putsxy
         .endm

print    .macro
         ldx #<\1
         ldy #>\1
         jsr puts
         .endm

