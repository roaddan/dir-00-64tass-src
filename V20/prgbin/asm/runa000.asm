;-----------------------------------------------------------
Version        =     "20261205-001234" 
;-----------------------------------------------------------
               .include    "e-v20-bashead-ex.asm"
               .include    "l-v20-bashead-ex.asm"
               .include    "strings-en.asm"
;               .include    "strings-fr.asm"
;-----------------------------------------------------------
main           .block
               jsr   isloaded
               bcc   runit
               jsr   loadfile       ; On charge la librairie absente.
runit          jmp   (adresse)   
               rts 
               .bend

;------------------------------------------------------------------------------
; Vérifie si la librairie est déja chargée en mémoire.
;------------------------------------------------------------------------------
isloaded       .block
               ldy   #$ff           ; Index-y à $FF
nextc          iny                  ; Indremente index-Y.
               lda   libmark,y      ; Charge une des lettre du marqueur lib.
               beq   finish         ; si 0 nous sommes à la fin.
               cmp   cantag,y       ; On compare la rom avec le cractere.
               beq   nextc          ; Il ext bon on saute au prochain
loadit         sec                  ; Carry a 1 indique pas chargé,
               rts
finish         clc                  ; Carry à 0 indique chargée.
               rts                  ; On sort avec le drapeau z à 1
libmark        .null "Canada"
               .bend

;------------------------------------------------------------------------------
; Charge la librairie déja compiler en mémoire.
;------------------------------------------------------------------------------
loadfile       .block
               lda   #<msg          ; Charge l'adresse du message LSB  
               sta   $fb            ; ... dans zp1
               lda   #>msg          ; ... et le MSB dans     
               sta   $fc            ; ... zp1+1
               jsr   puts           ; ... et l'affiche.
               lda   #<msg2         ; Charge l'adresse du message 2 LSB  
               sta   $fb            ; ... dans zp1
               lda   #>msg2         ; ... et le MSB dans     
               sta   $fc            ; ... zp1+1
               jsr   puts           ; ... et l'affiche.
doit           lda   #fnlen         ; Charge Acc. avec la longueur du nom.
               ldx   #<fname        ; Pointe $yyxx sur l'adresse de la chaine
               ldy   #>fname        ; ... du nom de fichier.
               jsr   $ffbd          ; Appel de : setnam.
               lda   #$01           ; Charge dans Acc. le # logique du nom.
               ldx   #8             ; Charge dans x le numero du Periph #8.
               ldy   #$01           ; Qui determine l'adresse destination?
                                    ; $01 : 2 premiers octets dans le fichier
                                    ; $00 : $yyxx
               jsr   $ffba          ; Appel de : setlfs
               lda   #$00           ; Quoi faire avec ce fichier?
                                    ; $00 : le charger en memoire.
                                    ; $01 : le vérifier.   
               jsr   $ffd5          ; Appel de : load
end            rts
               .bend

;------------------------------------------------------------------------------
; Inclusions des librairies.
;------------------------------------------------------------------------------

               .include    "l-v20-math.asm"
               .include    "l-v20-bitmap.asm"
               .include    "l-v20-conv.asm"
               .include    "l-v20-disk.asm"
          ;     .include    "l-v20-drawbox.asm"
          ;     .include    "l-v20-float.asm"
               .include    "l-v20-keyb.asm"
               .include    "l-v20-mem.asm"
               .include    "l-v20-opcodes.asm"
               .include    "l-v20-opcycles.asm"
               .include    "l-v20-oplenght.asm"
               .include    "l-v20-opmneumo.asm"
               .include    "l-v20-opmodes.asm"
               .include    "l-v20-push.asm"
               .include    "l-v20-screen.asm"
          ;     .include    "l-v20-showregs.asm"
               .include    "l-v20-string.asm"
          ;     .include    "l-v20-vectors.asm"
               .include    "e-v20-basic-map.asm"
               .include    "e-v20-kernal-map.asm"
               .include    "e-v20-bascmd-map.asm"
               .include    "e-v20-page0.asm"
               .include    "e-v20-vars.asm"
               .include    "e-v20-vic.asm"
               .include    "m-v20-utils.asm"

