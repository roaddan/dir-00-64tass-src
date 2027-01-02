;-----------------------------------------------------------------------------
; Projet...: 
; Fichier..: ex-basic.asm
; Auteur...: Daniel Lafrance
; Version..: 0.1.2
; Révision.: 20270101-000004
;-----------------------------------------------------------------------------
; Historique des révisions:
; --------------------------
; 2026-10-16 - Ajout et francisation des commentaires.
;-----------------------------------------------------------------------------

;-----------------------------------------------------------------------------
version  = "20270101" 
;-----------------------------------------------------------------------------
               .include "h-header-c64.asm"
               .enc     "none"
main           .block
               #tolower
               jsr   cls

               #print_xy 2,17,entetel01
               #print_xy 2,18,entetel02b
               #print_xy 2,19,entetel03   
               #print_xy 1,20,ligne   

               #print_xy 2,21,titre
               #print_xy 2,22,auteur
               #print_xy 2,23,edition
               #print_xy 2,24,pages
               #outcar homekey
               jsr   b_new
               rts
               .bend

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
               .include "l-c64-sid.asm"      ; ... d'utilisation du SID,
               .include "l-c64-vicii.asm"    ; ... d'utilisation du VICII,
               .include "l-c64-basic2.asm"   ; ... de routine utilisant Basic.
               .include "l-cbm-stack.asm"    ; ... de gestion de la pile.
               .include "l-cbm-mem.asm"      ; ... de gestion mémoire,
               .include "l-cbm-keyb.asm"     ; ... d'utilisation du clavier, 
               .include "l-cbm-disk.asm"     ; ... d'utilisation des media. 
               .include "l-cbm-conv.asm"     ; ... de conversions diverses, 
               .include "l-c64-showregs.asm"
romend         jmp   romend
;-----------------------------------------------------------------------------
; Chargement des constantes nécessaires aux librairies.
                                                  ; Les constantes associées; 
               .include "e-c64-kernal.asm"        ; ... au noyeau (Kernal),
               .include "e-c64-vicii.asm"         ; ... au VICII,
               .include "e-c64-basic2.asm"        ; ... à la ROM Basic,
               .include "e-c64-sid.asm"        ; ... au SID,
               .include "e-c64-sid-notes-ntsc.asm"; ... aux fréquences NTSC.
;-----------------------------------------------------------------------------
