;-----------------------------------------------------------------------------
; Projet...........: Étude du sid 
; Fichier..........: c64SoundPrg.asm
; Livre............: Commodore 64 SOUND Programming (269 pages)
; Auteur...........: Gareth Jones
; ISBN.............: 
; Exemple..........: 
; Système..........: Commodore 64 et 64c.
; Programmeur......: Daniel Lafrance.
; Date de création.: 30 Décembre 2026.
;-----------------------------------------------------------------------------

;-----------------------------------------------------------------------------
; inclusion de l'entête Basic f
;-----------------------------------------------------------------------------
               .include    "h-header-c64.asm"
;-----------------------------------------------------------------------------
; Le programme principal main.
;-----------------------------------------------------------------------------
main           .block
               jsr   push
               #tolower
;-----------------------------------------------------------------------------
; Met en place les couleurs de l'écran.
;-----------------------------------------------------------------------------
               lda   #vcyan         ; Bleu ocean pour ...
               sta   vicbordcol     ; ... la bordure, ...
               lda   #vblanc        ; ... blanc pour  ...
               sta   vicbackcol     ; ... le fond et  ...
               lda   #vbleu         ; ... noir pour   ...
               sta   carcol         ; ... les caractères.
               lda   #147           ; 147 = Effacement d'éctan.
               jsr   $ffd2          ; On efface l'écran
               #print      titre1
               #print      titre2
               #print_xy   4,12,startcmd
               jsr   sid_clear
;               lda   #%11111111
;               sta   sidpwlo1
;               lda   #%00000111
;               sta   sidpwhi1
               lda   #<la4
               sta   sidfrelo1
               lda   #>la4
               sta   sidfrehi1
               lda   #%00111010     ; Attack/Decay
               sta   sidatdcy1
               lda   #%00000000     ; Sustain/Release
               sta   sidsurel1
               lda   #sidsawtooth | sidgate
               sta   sidvcreg1
               lda   #15
               sta   sidsigvol
now            jsr   kstop
               bne   now
               jsr   sid_clear
               ;-----------------------------------------------------------------
               ; Prépare le retour à basic.
               ;-----------------------------------------------------------------
maindone       jsr   pop
               rts
               .bend
;-----------------------------------------------------------------------------
; Inclusion des constantes et des librairies.
;-----------------------------------------------------------------------------
            .include    "local-francais.asm"
            .include    "v-c64-vars.asm"
            .include    "v-cbm-vars.asm"

            .include    "e-c64-basic2.asm"
            .include    "e-c64-kernal.asm"
            .include    "e-c64-sid.asm"
            .include    "e-c64-sid-notes-ntsc.asm"
;            .include    "e-c64-sid-notes-pal.asm"
            .include    "e-c64-vicii.asm"
            .include    "m-c64-utils.asm"

            .include    "l-c64-timer.asm"
            .include    "l-c64-sid.asm"
            .include    "l-c64-vicii.asm"
            .include    "l-c64-basic2.asm"

            .include    "l-cbm-keyb.asm"
            .include    "l-cbm-stack.asm"
            .include    "l-cbm-conv.asm"
            .include    "l-cbm-mem.asm"
;-----------------------------------------------------------------------------
; Fin du code.
;-----------------------------------------------------------------------------
