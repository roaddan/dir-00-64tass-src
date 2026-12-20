;---------------------------------------
; fichier.: l-stack.s
; auteur..: daniel lafrance
; creation: 20261121
;---------------------------------------

;---------------------------------------
; sous-routines qui sauvegardent et de
; recuperent les registres et les
; pointeurs importants sur la piles.
;---------------------------------------

;---------------------------------------
; Pousse tous les registres sur la pile
; ainsi que les registres pointeur zpage
; en replacant l'adresse de retour au
; bas de celle-ci.
;---------------------------------------
pushall
         .block
         ;-----------------------------
         ;stack=pcl,pch
         ;-----------------------------
         php      ;place sr sur la pile
         sta ra   ;sauve acc.
         pla      ;prend sr de la pile
         sta sr   ;sauve reg status
         ;-----------------------------
         ;stack=pcl,pch
         ;-----------------------------
         ;adresse de retour actuelle
         ;-----------------------------
         pla     ;s>pch
         sta pc   ;sauve pcl
         pla      ;s>
         sta pc+1 ;sauve pch
         ;-----------------------------
         ;les pointeurs zero-page
         ;-----------------------------
         ;stack=
         ;-----------------------------
         lda $fb  ;chrg lsb de ptr zp1
         pha      ;le place sur la pile
         lda $fc  ;chrg msb ptr zp1
         pha      ;le place sur la pile
         lda $fd  ;chrg lsb ptr zp2
         pha      ;le place sur la pile
         lda $fe  ;chrg msb ptr zp2
         pha      ;le place sur la pile
         ;-----------------------------
         ;stack=fe,fd,fc,fb
         ;-----------------------------
         ;les registres sur la pile
         ;-----------------------------
         lda sr   ;chrg sr et le
         pha      ;le place sur la pile
         lda ra   ;chrg acc. et le
         pha      ;le place sur la pile
         txa      ;tfr x dans a et le
         pha      ;le place sur la pile
         tya      ;tfr y dans a et le
         pha      ; place sur la pile.
         ;-----------------------------
         ;stack=y,x,a,sr,fe,fd,fc,fb
         ;-----------------------------
         ;adresse de retour actuelle
         ;-----------------------------
         ;stack=y,x,a,srfe,fd,fc,fb
         lda pc+1 ;chrg pch et le
         pha      ;le place sur la pile
         lda pc   ;chrg pcl et le
         pha      ;le place sur la pile
         ;-----------------------------
         ;stack=pcl,pch,y,x,a,...,fc,fb
         ;-----------------------------
         ;replace les registres comme
         ; a l'entree de la routine.
         ;-----------------------------
         lda sr   ;recup. reg. status
         pha      ;le place sur la pile
         lda ra   ;recup. acc.
         plp      ;recup. sr de la pile
         rts      ;retour.
         ;-----------------------------
         ;stack=pcl,pch,y,x,a,...,fc,fb
         ;-----------------------------
         .bend

;---------------------------------------
; Reprend tous les registres de la pile
; ainsi que les registres pointeur zpage
; en replacant l'adresse de retour au
; bas de celle-ci.
;---------------------------------------
popall
         .block
         ;-----------------------------
         ;stack=pcl,pch,y,x,a,...,fc,fb
         ;-----------------------------
         ;sauvegarde des registres pc
         ;-----------------------------
         pla      ;recup pcl de la pile
         sta pc   ;sauve pcl
         pla      ;recup pch de la pile
         sta pc+1 ;sauve pch
         ;-----------------------------
         ;stack=y,x,a,...,fc,fb
         ;-----------------------------
         ;recuperation des registres
         ;-----------------------------
         pla      ;recup. y de la pile
         tay      ; et le transfert
         pla      ;recup. x de la pile
         tax      ; et le transfert
         pla      ;recup. a de la pile
         sta ra   ; et le sauvegarde
         pla      ;recup sr de la pile
         sta sr   ; et le sauvegarde
         ;-----------------------------
         ;stack=fe,fd,fc,fb
         ;-----------------------------
         ;recuperation des ptrs zpage
         ;-----------------------------
         pla      ;recup. msb de zpage2
         sta $fe  ; et le replace.
         pla      ;recup. lsb de zpage2
         sta $fd  ; et le replace.
         pla      ;recup. msb de zpage1
         sta $fc  ; et le replace.
         pla      ;recup. lsb de zpage1
         sta $fb  ; et le replace.
         ;-----------------------------
         ;stack=
         ;-----------------------------
         ;replace les registres comme
         ; a l'entree de la routine.
         ;-----------------------------
         ;adresse de retour presente
         ;-----------------------------
         lda pc+1 ;recup le msb de pc
         pha      ; replace sur la pile
         lda pc   ;recup le lsb de pc
         pha      ; replace sur la pile
         lda sr   ;recup. reg. status
         pha      ; replace sur la pile
         lda ra   ;recup reg. acc.
         plp      ;recup. reg status
         rts
         ;-----------------------------
         ;stack=pcl,pch
         ;-----------------------------
         .bend

;---------------------------------------
; Pousse tous les registres sur la pile
; en replacant l'adresse de retour au
; bas de celle-ci.
;---------------------------------------
push
         .block
         ;-----------------------------
         ;stack=pcl,pch
         ;-----------------------------
         php      ;place sr sur la pile
         sta ra   ;sauve acc.
         pla      ;prend sr de la pile
         sta sr   ;sauve reg status
         ;-----------------------------
         ;stack=pcl,pch
         ;-----------------------------
         ;adresse de retour actuelle
         ;-----------------------------
         pla     ;s>pch
         sta pc   ;sauve pcl
         pla      ;s>
         sta pc+1 ;sauve pch
         ;-----------------------------
         ;les pointeurs zero-page
         ;-----------------------------
         ;stack=
         ;-----------------------------
         ;les registres sur la pile
         ;-----------------------------
         lda sr   ;chrg sr et le
         pha      ;le place sur la pile
         lda ra   ;chrg acc. et le
         pha      ;le place sur la pile
         txa      ;tfr x dans a et le
         pha      ;le place sur la pile
         tya      ;tfr y dans a et le
         pha      ; place sur la pile.
         ;-----------------------------
         ;stack=y,x,a,sr
         ;-----------------------------
         ;adresse de retour actuelle
         ;-----------------------------
         ;stack=y,x,a,sr
         lda pc+1 ;chrg pch et le
         pha      ;le place sur la pile
         lda pc   ;chrg pcl et le
         pha      ;le place sur la pile
         ;-----------------------------
         ;stack=pcl,pch,y,x,a,sr
         ;-----------------------------
         ;replace les registres comme
         ; a l'entree de la routine.
         ;-----------------------------
         lda sr   ;recup. reg. status
         pha      ;le place sur la pile
         lda ra   ;recup. acc.
         plp      ;recup. sr de la pile
         rts      ;retour.
         ;-----------------------------
         ;stack=pcl,pch,y,x,a,sr
         ;-----------------------------
         .bend

;---------------------------------------
; Reprend tous les registres de la pile
; en replacant l'adresse de retour au
; bas de celle-ci.
;---------------------------------------
pop
         .block
         ;-----------------------------
         ;stack=pcl,pch,y,x,a,sr
         ;-----------------------------
         ;sauvegarde des registres pc
         ;-----------------------------
         pla      ;recup pcl de la pile
         sta pc   ;sauve pcl
         pla      ;recup pch de la pile
         sta pc+1 ;sauve pch
         ;-----------------------------
         ;stack=y,x,a,sr
         ;-----------------------------
         ;recuperation des registres
         ;-----------------------------
         pla      ;recup. y de la pile
         tay      ; et le transfert
         pla      ;recup. x de la pile
         tax      ; et le transfert
         pla      ;recup. a de la pile
         sta ra   ; et le sauvegarde
         pla      ;recup sr de la pile
         sta sr   ; et le sauvegarde
         ;-----------------------------
         ;stack=
         ;-----------------------------
         ;replace les registres comme
         ; a l'entree de la routine.
         ;-----------------------------
         ;adresse de retour presente
         ;-----------------------------
         lda pc+1 ;recup le msb de pc
         pha      ; replace sur la pile
         lda pc   ;recup le lsb de pc
         pha      ; replace sur la pile
         lda sr   ;recup. reg. status
         pha      ; replace sur la pile
         lda ra   ;recup reg. acc.
         plp      ;recup. reg status
         rts
         ;-----------------------------
         ;stack=pcl,pch
         ;-----------------------------
         .bend

