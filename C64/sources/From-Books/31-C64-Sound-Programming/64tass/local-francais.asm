;-----------------------------------------------------------------------------
; bonjour
;-----------------------------------------------------------------------------
;  ---------------> "0123456789012345678901234567890123456789
eot            =     0
titre1         .byte $0d,$20,b_rvs_on,b_mauve
               .text "                                      "
               .byte b_rvs_off,$0d,$20,b_rvs_on
               .text "   Essaies de sons sur sid c64/c64c   "
               .byte b_rvs_off,$0d,$20,b_rvs_on
               .text "   en assembleur 64tass sous linux.   "
               .byte b_rvs_off,$0d,$20,b_rvs_on
               .text "                                      "
               .byte b_rvs_off,$0d,$20,b_rvs_on
               .text "    Librairies par Daniel Lafrance.   "
               .byte b_rvs_off,$0d,eot

titre2         .byte $20,b_rvs_on,b_mauve
               .text "                                      "
               .byte b_rvs_off,$0d,$20,b_rvs_on
               .text " Livre:                               "
               .byte b_rvs_off,$0d,$20,b_rvs_on
               .text "    Commodore 64 SOUND Programming    "
               .byte b_rvs_off,$0d,$20,b_rvs_on
               .text "  Page X, Exem. #X: Jouer LA #4 NTSC. "
               .byte b_rvs_off,$0d,$20,b_rvs_on
               .text "                                      "
               .byte b_rvs_off,$0d,$0d,$0d,b_black,eot

startcmd       .null "Appuyez [RUN/STOP] pour quitter."  
