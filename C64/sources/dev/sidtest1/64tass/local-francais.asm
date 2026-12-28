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
               .text "    Livre: C64 SID AUDIO (c) 2026.    "
               .byte b_rvs_off,$0d,$20,b_rvs_on
               .text " Page 3, Exem. #1: Jouer un LA5 NTSC. "
               .byte b_rvs_off,$0d,$20,b_rvs_on
               .text "                                      "
               .byte b_rvs_off,$0d,$0d,$0d,b_black,eot

startcmd       .null "Appuyez [RUN/STOP] pour quitter."  
