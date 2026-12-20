;---------------------------------------
; fichier.....: l-stdio.s
; type fichier: librairie
; auteur......: daniel lafrance
; creation....: 20261126
;---------------------------------------
; pour fonctionner ce fichier necessite
; l'inclusion de:
;
;         .include "c-kernal.s"
;         .include "c-vicii.s"
;
;---------------------------------------

;---------------------------------------
; scrinit; place l'ecran dans un mode
; de couleurs lisible a la vic20.
;---------------------------------------
scrinit
         .block
         php         ; sauve status
         pha         ; ... et acc.
         lda #$06    ; bleu pour les
         sta carcol  ; ... caracteres.
         lda #$03    ; cyan pour la
         sta vborder ; ... bordure.
         lda #$01    ; blanc pour le
         sta vbakgnd ; ... fond.
         lda #smajmin; jeu car. min/maj
         jsr putch   ; le selectionne.
         ;jsr cls     ; efface l'ecran.
         pla         ; recupere acc.
         plp         ; ... et status.
         rts         ; bebye!
         .bend

;---------------------------------------
; efface l'ecran et place le curseur a
; la position home (0,0).
;---------------------------------------
cls
         .block
         php         ; sauve status
         pha         ; ... et acc.
         lda #sclear ; efface l'ecran.
         jsr putch   ; l'execcute.
         pla         ; recupere acc.
         plp         ; ... et status.
         rts         ; bebye!
         .bend

;---------------------------------------
; positionne le curseur a la position
; x la colonne et y la ligne.
;---------------------------------------
gotoxy
         .block
         php         ; sauve status
         pha         ; ... et acc.
                     ;on echange x et y
         txa         ;x->a
         pha         ;a-> sur stack
         tya         ;y->a
         tax         ;a->x
         pla         ;stack->a
         tay         ;a->y
         clc         ;c=0 pour set
         jsr vplot   ;positionne
         pla         ;recupere acc.
         plp         ;... et status.
         rts         ; bebye!
         .bend

;---------------------------------------
; puts: affiche une chaine de caracteres
; se terminant par $00 et pointee par
; $yyxx.
;---------------------------------------
puts
         .block
         php        ;sauvegarde status
         pha        ;... et acc.
         stx zp1    ;place l'adresse
         sty zp1+1  ;... sur zp1.
         ldy #$00   ;index a zero.
         .bend
szp1     ;>>>> point entree putsxy
         .block
next     lda (zp1),y;lit caractere.
         beq out    ;$00? oui on sort.
         jsr putch  ;non, on l'affiche
         iny        ;avance index.
         jmp next   ;au prochain.
out      pla        ; recupere acc.
         plp        ; ... et status.
         rts        ; bebye!
         .bend

;---------------------------------------
; affiche une chaine a la position
; indiquee par les deux premiers
; octets donnees a l'adresse donnee par
; yyxx.
;---------------------------------------
putsxy
         .block
         php        ;sauvegarde status
         pha        ;... et acc.
         stx zp1    ;lsb adr dans zp1
         sty zp1+1  ;msb adr dans zp1+1
         ldy #$00   ;index a 0
         .bend
xyszp1   ;>>>> point entree putscxy
         .block
         lda (zp1),y;chrg et tfr la
         tax        ; coordonnee x
         iny        ;inc index
         tya        ;place y sur
         pha        ; la pile
         lda (zp1),y;chrg et tfr la
         tay        ; coordonnee y
         jsr gotoxy ;positionne curseur
         pla        ;recupere
         tay        ;y de la pile
         iny        ;avancel<index
         jmp szp1   ;saute vers puts
         .bend

;---------------------------------------
; affiche une chaine de caracteres ze
; dont les 3 premiers octets indiquent
; la couleur et la position (x,y).
;---------------------------------------
putscxy
         .block
         php        ;sauvegarde status
         pha        ;... et acc.
         stx zp1    ;lsb adr dans zp1
         sty zp1+1  ;msb adr dans zp1+1
         ldy #$00   ;index a 0
         lda (zp1),y;chrg la couleur
         sta carcol ;... des caracteres.
         iny        ;incremente l'index
         jmp xyszp1 ;saute vers putsxy
         .bend

;---------------------------------------
; sauve/recupere la position du curseur
; c=1 sauvegarde, c=0 recupere
; les coordonnees obtenues par (plot)
; sont inversees dans les noms des
; registres vs les noms logiques de
; leurs significations.
; x = ligne au lieu de colonne et
; y = colonne au lieu de ligne.
;---------------------------------------
cursor
         .block
         php        ;sauvegarde status
         pha        ;... et acc.
         bcc repla  ;c=1 alors replacrs
sauve    jsr vplot  ;c=0 get crs pos
         sty cx     ;sauve pos x
         stx cy     ;sauve pos y
         lda carcol ;lit la couleur
         sta bcol   ;sauve la couleur
         jmp out    ;on sort
repla    ldx cy     ;chrg x dans y.
         ldy cx     ;chrg y dans x
         jsr vplot  ;positionne curs
         lda bcol   ;chrg la couleur
         sta carcol ;ecrit la couleur
out      pla        ; recupere acc.
         plp        ; ... et status.
         rts        ; bebye!
bcol     = libre3fc ;$03fc
cx       = bcol+1   ;$03fd
cy       = bcol+2   ;$03fe
         .bend

;---------------------------------------
; sauvegarde la position du curseur et
; la couleur du texte par l'appel de la
; sous-routine "cursor".
;---------------------------------------
cursave
         .block
         php        ;sauvegarde status
         pha        ;... et acc.
         sec        ;c=1 pour sauvegarde
         .bend
curs     ;point d'entree pour curput
         .block
         jsr cursor
         pla         ; recupere acc.
         plp         ; ... et status.
         rts         ; bebye!
         .bend

;---------------------------------------
; replace le curseur a sa  position
; sauvegarde et la couleur du texte.
;---------------------------------------
curput
         .block
         php        ;sauvegarde status
         pha        ;... et acc.
         clc        ;c=0 pour recuperer
         jmp curs   ;saute au point d
         .bend

;---------------------------------------
; incremente le pointeur 16 bits zp1
;---------------------------------------
inczp1
         .block
         php        ;sauvegarde status
         pha        ;... et acc.
         clc        ;c=0 pour adc
         lda zp1    ;chrg le lsb
         adc #$01   ;y ajoute 1
         sta zp1    ;sauve le lsb
         bcc norep  ;c=0 pas de report
         inc zp1+1  ;fait report au msb
norep    pla        ;recupere acc.
         plp        ;... et status.
         rts        ;bebye!
         .bend

;---------------------------------------
; decremente le pointeur 16 bits zp1
;---------------------------------------
deczp1
         .block
         php        ;sauvegarde status
         pha        ;... et acc.
         lda zp1    ;chrg le lsb.
         sec        ;c=1 pour sbc
         sbc #$01   ;soustrait 1
         sta zp1    ;sauve le lsb
         bcs nobor  ;c=1 pas d'emprunt
         dec zp1+1  ;reporte l'emprunt
nobor    pla        ;recupere acc.
         plp        ;... et status.
         rts        ;bebye!
         .bend

;---------------------------------------
; incremente le pointeur 16 bits zp2
;---------------------------------------
inczp2
         .block
         php        ;sauvegarde status
         pha        ;... et acc.
         clc        ;c=0 pour adc
         lda zp2    ;chrg le lab
         adc #$01   ;y ajoute 1
         sta zp2    ;sauve le lsb
         bcc norep  ;c=0 pas de report
         inc zp2+1  ;fait report au msb
norep    pla        ;recupere acc.
         plp        ;... et status.
         rts        ;bebye!
         .bend

;---------------------------------------
; decremente le pointeur 16 bits zp2
;---------------------------------------
deczp2
         .block
         php        ;sauvegarde status
         pha        ;... et acc.
         lda zp2    ;chrg le lsb
         sec        ;c=1 pour sbc
         sbc #$01   ;soustrait 1
         sta zp2    ;sauve le lsb
         bcs nobor  ;c=1 pas d'emprunt
         dec zp2+1  ;reporte l'emprunt
nobor    pla        ;recupere acc.
         plp        ;... et status.
         rts        ;bebye!
         .bend
;---------------------------------------

