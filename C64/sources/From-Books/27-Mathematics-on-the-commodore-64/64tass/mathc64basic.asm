;-----------------------------------------------------------------------------
; Projet...: 
; Fichier..: mathc64basic.asm
; Auteur...: Daniel Lafrance
; Version..: 0.1.2
; Révision.: 20261224-b
;-----------------------------------------------------------------------------
; Historique des révisions:
; --------------------------
; 2026-10-16 - Ajout et francisation des commentaires.
;-----------------------------------------------------------------------------

;-----------------------------------------------------------------------------
version  = "20261224     " 
;-----------------------------------------------------------------------------
               .include "h-header-c64.asm"
               .enc     "none"
main           .block
               #mescol
               jsr   bookinfo
wait           jsr   getkey
               cmp   #95
               bne   wait
               jsr   cls
               #toupper
               jmp   k_coldstart    ; Basic soft start.
out            rts
               .bend

bookinfo       .block
               jsr   push
               jsr   cls
               #tolower
               #printcxy    entete1
               #printcxy    entete2
               #locate      1,3
               ldx   #38
               lda   #45
               jsr   putnch
               #printcxy   titre
               #printcxy   pages
               #printcxy   auteur
               #printcxy   editeur
               #printcxy   edition
               #printcxy   isbn
               #printcxy   codeur
               #printcxy   titre
               #printcxy   exit
               jsr   pop
               rts
               .bend
entete1        .byte 01,03,01
               .null "Les programmes de cette disquette"
entete2        .byte 01,08,02
               .null "proviennent du livre :"

titre          .byte 03,00,04
               .text "Titre..:"
               .byte 158
               .null "Mathematics on the Commodore 64"

pages          .byte 03,00,06
               .text "# PAGES:"
               .byte 158
               .null "159, 14 chapitres"

auteur         .byte 03,00,05
               .text "Auteur.:"
               .byte 158
               .null "Czes Kosniowski"

editeur        .byte 03,00,07
               .text "Editeur:"
               .byte 158
               .null "Sunshine books (Scot Press Ltd.)"

edition        .byte 03,00,08
               .text "Paru...:"
               .byte 158
               .null "1982, Reedition 1983"

isbn           .byte 03,00,09
               .text "ISBN...:"
               .byte 158
               .null "0 946408 14 9"

codeur         .byte 03,00,10
               .text "Codeur.:"
               .byte 158
               .null "Daniel Lafrance"

exit           .byte crose,10,23
               .null "[ESC] pour quitter."

;-----------------------------------------------------------------------------
; Inclure mes propres librairies.
;-----------------------------------------------------------------------------
; Chargement des macros locales.
               .include "local-macros.asm"       ; Macros de ce programmes
;-----------------------------------------------------------------------------
; ... et du code spécifique au programmes.
;-----------------------------------------------------------------------------
               .include "local-code.asm"     ; Les routines de ce programme.
;-----------------------------------------------------------------------------
; Chargement des variables locales
;-----------------------------------------------------------------------------
               .include "local-variables.asm"       ; Variables de ce programme.
;-----------------------------------------------------------------------------
; Chargement des chaines de caractères locales.
;-----------------------------------------------------------------------------
               .include "local-francais.asm"     ; Les chaines en français.
;               .include "local-english.asm"     ; Les chaines en anglais.
;-----------------------------------------------------------------------------
; Chargement des constantes locales.
;-----------------------------------------------------------------------------
;               .include "local-const.asm"
;-----------------------------------------------------------------------------
; Inclure les macros globales.
;-----------------------------------------------------------------------------
; Chargement des macros globales 
               .include "m-c64-utils.asm"    ; Macros générales du C64
;-----------------------------------------------------------------------------
; Chargement en RAM des variables des librairies à la suite du programme.
;-----------------------------------------------------------------------------
               .include "v-c64-vars.asm"     ; Les variables générales du C64.
               .include "v-cbm-vars.asm"
               .include "v-c64-showregs.asm"
;-----------------------------------------------------------------------------
; Chargement des librairies à la page $C000.
;-----------------------------------------------------------------------------
               *=$c000                       ; Les librairies de code:
romstart       jmp   romstart
               .include "l-c64-timer.asm"    ; ... divers de delais,  
               .include "l-c64-vicii.asm"    ; ... d'utilisation du VICII,
               .include "l-c64-basic2.asm"   ; ... de routine utilisant Basic.
               .include "l-cbm-stack.asm"    ; ... de gestion de la pile.
               .include "l-cbm-mem.asm"      ; ... de gestion mémoire,
               .include "l-cbm-keyb.asm"     ; ... d'utilisation du clavier, 
               .include "l-cbm-conv.asm"     ; ... de conversions diverses, 
               .include "l-c64-showregs.asm"
;               .include "l-cbm-disk.asm"     ; ... d'utilisation des media. 
;               .include "l-c64-sid.asm"      ; ... d'utilisation du SID,
romend         jmp   romend
;-----------------------------------------------------------------------------
; Chargement des constantes nécessaires aux librairies.
                                                  ; Les constantes associées; 
               .include "e-c64-kernal.asm"        ; ... au noyeau (Kernal),
               .include "e-c64-vicii.asm"         ; ... au VICII,
               .include "e-c64-basic2.asm"        ; ... à la ROM Basic,
;               .include "e-c64-sid-ii.asm"        ; ... au SID,
;               .include "e-c64-sid-notes-ntsc.asm"; ... aux fréquences NTSC.
;-----------------------------------------------------------------------------
