;-----------------------------------------------------------------------------
; Projet...: ex-basic.asm
; Fichier..: local-francais.asm
; Auteur...: Daniel Lafrance
; Version..: 0.1.2
; Révision.: 20270101-000001
;-----------------------------------------------------------------------------
; Historique des révisions:
; --------------------------
; 2027-01-01 - Ajout et francisation des commentaires.
;-----------------------------------------------------------------------------
eot            =     0
entetel01      .byte bwhite
               .null "Ce disque contient les differents"
entetel02a     .byte bwhite
               .null "exemples et exercices assembleur"
entetel02b     .byte bwhite
               .null "exemples et exercices basic"
entetel03      .byte bwhite
               .null "proposees dans le livre :"         
ligne          .byte bltgreen
               .null "--------------------------------------"


titre          .byte bwhite
               .text "Titre.: "
               .byte bcyan 
               .null "Mastering the Commodore 64"
auteur         .byte bwhite
               .text "Auteur: "
               .byte bcyan
               .null "Mark Greenshields"
edition        .byte bwhite
               .text "Sortie: "
               .byte bcyan 
               .null "1983 reedition 2020"
pages          .byte bwhite
               .text "#Pages: "
               .byte bcyan 
               .null "184"

vide           .null "                                      "
               