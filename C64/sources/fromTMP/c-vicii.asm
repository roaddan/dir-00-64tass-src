;---------------------------------------
; fichier.: c-vicii.s
; auteur..: D. Lafrance, quebec, canada
; f-type..: constantes
; creation: 20261124
; version.: 0.0.1
; revision:
;---------------------------------------
vic      = $d000   ; adresse de base
vsprt0x  = vic+$00;sprite 0 x
vsprt0y  = vic+$01;sprite 0 y
vsprt1x  = vic+$02;sprite 1 x
vsprt1y  = vic+$03;sprite 1 y
vsprt2x  = vic+$04;sprite 2 x
vsprt2y  = vic+$05;sprite 2 y
vsprt3x  = vic+$06;sprite 3 x
vsprt3y  = vic+$07;sprite 3 y
vsprt4x  = vic+$08;sprite 4 x
vsprt4y  = vic+$09;sprite 4 y
vsprt5x  = vic+$0a;sprite 5 x
vsprt5y  = vic+$0b;sprite 5 y
vsprt6x  = vic+$0c;sprite 6 x
vsprt6y  = vic+$0d;sprite 6 y
vsprt7x  = vic+$0e;sprite 7 x
vsprt7y  = vic+$0f;sprite 7 y
vsprtb8  = vic+$10;bit 8 des pos x
vmscfnc  = vic+$11
vraster  = vic+$12
vlpenhp  = vic+$13
vlpenvp  = vic+$14
vsprtct  = vic+$15
vctrlfn  = vic+$16
vsprtvx  = vic+$17
vmemptr  = vic+$18
virqreg  = vic+$19
virqens  = vic+$1a
vbkprio  = vic+$1b
vspmcol  = vic+$1c
vsprthx  = vic+$1d
vspcoli  = vic+$1e
vsbkcol  = vic+$1f
vborder  = vic+$20
vbakgnd  = vic+$21
vbkcol0  = vic+$21
vbkcol1  = vic+$22
vbkcol2  = vic+$23
vbkcol3  = vic+$24
vsmcol0  = vic+$25
vsmcol1  = vic+$26
vsp0col  = vic+$27
vsp1col  = vic+$28
vsp2col  = vic+$29
vsp3col  = vic+$2a
vsp4col  = vic+$2b
vsp5col  = vic+$2c
vsp6col  = vic+$2d
vsp7col  = vic+$2e
;---------------------------------------

