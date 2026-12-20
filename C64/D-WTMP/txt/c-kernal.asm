;---------------------------------------
; fichier.: kernal-c.s
; auteur..: D. Lafrance, quebec, canada
; f-type..: constantes
; creation: 20261124
; version.: 0.0.1
; revision:
;---------------------------------------

;---------------------------------------
; constantes sur les elements importants
;---------------------------------------
u6510ddr = $00     ;reg. direction cpu
                   ;def.%xx101111 0=in
u6510map = $01     ;reg, carthog. mem.
                   ;bit0: loram $a000
                   ; 0/1 ram/rom-basic
                   ;bit1: hiram $e000
                   ; 0/1 ram/rom-kernal
                   ;bit2: chargen sig
                   ; 0/1 e-s/chargen
                   ;bit3: sortie ligne
                   ; (data out)
                   ;bit4: dataset btn
                   ; 0=appuye 1=relache
                   ;bit5: dataser mtr
                   ; 1=marche 0=arret
                   ;bit6: non utilise
                   ;bit7: non utilise
libre02  = $02     ;non utilise
fpptr1   = $03     ;fpvarptr1, 2 octets
fpptr2   = $05     ;fpvarptr2, 2 octets
verchk   = $0a     ;0=charger, 1=verif.
fac1     = $61     ;fac1 6 octets.
chrget   = $73
chrgot   = $79
curfnlen = $b7     ;long. nom. fich.
curfnsec = $b9     ;adresse sec.
curdevno = $ba     ;no. periph. actuel
curfptr  = $bb     ;ptr fichier actuel
stal     = $c1     ;adr. debut chrg/sav
ndx      = $c6     ;nbr. car. tampon kb
zpage1   = $fb     ;ptr1 zpage (word)
zpage2   = $fd     ;ptr2 zpage (word)
zp1      = zpage1
zp2      = zpage2
kbbuff   = $0277   ;tampon clavier 16B.
carcol   = $0286   ;couleur $ffd2
curscol  = $0287   ;coul. car. curseur
scrpage  = $0288   ;scrtop = ? * 256
xmax     = $0289   ;max kbbuff size
rptflg   = $028a   ;cles repetee
shflag   = $028d   ;ctrl-logo-shift flag
mode     = $0291   ;maj/grf-maj/min flag
libre2a7 = $02a7   ;89 octets libres
palntsc  = $02a6   ;0=ntsc, 1=pal
libre344 = $0344   ;8 octets libres
tapebuff = $033c   ;Tampon 193 octets
libre3fc = $03fc   ;4 octets libres
                   ;total 301 octets
;---------------------------------------
; memoire video.
;---------------------------------------
scrram0  = $0400   ;memoire ram initiale
scrram1  = $0500   ;1024 a 2047
scrram2  = $0600
scrram3  = $0700
basicsta = $0801   ;debut pgm bas util.
basicrom = $a000   ;rom routines basic
chargen  = $d000   ;rom matrice car.
sid      = $d400   ;base du sid
colram0  = $d800   ;memoire couleur
colram1  = $d900   ;55296 a 56319
colram2  = $da00
colram3  = $db00
;colramptr .word colram0,colram1
;          .word colram2,colram3
;---------------------------------------
; complex interface adaptor #1
;---------------------------------------
cia1     = $dc00   ;cia1 base
cia1pra  = cia1    ;pa
cia1prb  = cia1+1  ;pb
cia1ddra = cia1+2  ;pa reg. direction
cia1ddrb = cia1+3  ;pb reg. direction
cia1talo = cia1+4  ;lsb minuteur a
cia1tahi = cia1+5  ;msb minuteur a
cia1tblo = cia1+6  ;lsb minuteur b
cia1tbhi = cia1+7  ;msb minuteur b
cia1todt = cia1+8  ;tod-millisecondes
cia1tods = cia1+9  ;tod-seconde
cia1todm = cia1+10 ;tod-minute
cia1todh = cia1+11 ;tod-heure
cia1sdr  = cia1+12 ;reg. donnee serie
cia1icr  = cia1+13 ;reg. ctrl. interupt
cia1cra  = cia1+14 ;reg. controle porta
cia1crb  = cia1+15 ;reg. controle portb
;---------------------------------------
; complex interface adaptor #2
;---------------------------------------
cia2     = $dd00   ;cia2 base
cia2pra  = cia2    ;pa
cia2prb  = cia2+1  ;pb
cia2ddra = cia2+2  ;pa reg. direction
cia2ddrb = cia2+3  ;pb reg. direction
cia2talo = cia2+4  ;lsb minuteur a
cia2tahi = cia2+5  ;msb minuteur a
cia2tblo = cia2+6  ;lsb minuteur b
cia2tbhi = cia2+7  ;msb minuteur b
cia2todt = cia2+8  ;tod-millisecondes
cia2tods = cia2+9  ;tod-seconde
cia2todm = cia2+10 ;tod-minute
cia2todh = cia2+11 ;tod-heure
cia2sdr  = cia2+12 ;reg. donnee serie
cia2icr  = cia2+13 ;reg. ctrl. interupt
cia2cra  = cia2+14 ;reg. controle porta
cia2crb  = cia2+15 ;reg. controle portb
;---------------------------------------
; codes de couleur a utiliser avec
; l'appel de la fonction kernal $ffd2.
;---------------------------------------
;les couleurs anglais et francais
;=================================
sblack   = $90
snoir    = sblack
swhite   = $05
sblanc   = swhite
sred     = $1c
srouge   = sred
scyan    = $9f
socean   = scyan
smagenta = $9c
smauve   = smagenta
sgreen   = $1e
svert    = sgreen
sblue    = $1f
sbleu    = sblue
syellow  = $9e
sjaune   = syellow
sorange  = $81
sbrown   = $95
sbrun    = sbrown
spink    = $96
srose    = spink
sdkgray  = $97
sgrisf   = sdkgray
smdgray  = $98
sgrism   = smdgray
sltgreen = $99
svertp   = sltgreen
sltblue  = $9a
sbleup   = sltblue
sltgray  = $9b
sgrisp   = sltgray
;-------------------
; codes de couleurs
;-------------------
eblack   = $00
enoir    = eblack
ewhite   = $01
eblanc   = ewhite
ered     = $02
erouge   = ered
ecyan    = $03
eocean   = ecyan
emagenta = $04
emauve   = emagenta
egreen   = $05
evert    = egreen
ebleu    = $06
eblue    = ebleu
eyellow  = $07
ejaune   = eyellow
eorange  = $08
ebrown   = $09
ebrun    = ebrown
epink    = $0a
erose    = epink
edgray   = $0b
egrisf   = edgray
emgray   = $0c
egrism   = emgray
elgreen  = $0d
evertp   = elgreen
elblue   = $0e
ebleup   = elblue
elgray   = $0f
egrisp   = elgray
;---------------
; inverse video
;---------------
ssrevvid = $12     ;vers inverse video
snormvid = $92     ;vers normal video
;------------------
; jeu de caractere
;------------------
sblockcs = $08     ;bloque [shift]+[cbm]
sunblkcs = $09     ;permet [shift]+[cbm]
smajmin  = $0e     ;choisi jeu maj/min
stxtgrph = $8e     ;choisi jeu maj/graph
;------------------------
; deplacement du curseur
;------------------------
scursup  = $11     ;descend 1 ligne
scursdn  = $91     ;monte 1 ligne
scursri  = $1d     ;1 position a droite
scurslf  = $9d     ;1 position a gauche
shome    = $13     ;curseur home
sclear   = $93     ;efface l'ecran
sdelete  = $14     ;efface car au curs
sinsert  = $94     ;insere car au curs
sreturn  = $0d     ;enter
sshretn  = $8d     ;crlf
;-----------------
; clefs fonctions
;-----------------
sf1      = $85
sf2      = $86
sf3      = $87
sf4      = $88
sf5      = $89
sf6      = $8a
sf7      = $8b
sf8      = $8c
;----------------
; autres touches
;----------------
sesc     = $5f
sexp     = $5e
sstop    = $03
;--------------------
; fonction du kernal
;--------------------
ksetprms = $e1d4
kscnkey  = $ea87
ktalk    = $ed09
klisten  = $ed0c
klisten2 = $edb9
ktksa    = $edc7
kciout   = $eddd
kuntlk   = $edef
kunlsn   = $edfe
kacptr   = $ee13
kgetin   = $f13e
kchrin   = $f157
kchrout  = $f1ca
kchkin   = $f20e
kcchkout = $f250
kclose   = $f291
kclall   = $f32f
kclrchn  = $f333
kopen    = $f34a
kload    = $f49e
ksave    = $f5dd
kudtim   = $f69b
krdtim   = $f6dd
ksettim  = $f6e4
kstop    = $f6ed
krestor  = $fd15
kvector  = $fd1a
kramtas  = $fd50
kioinit  = $fda3
ksetnam  = $fdf9
ksetlfs  = $fe00
kreadst  = $fe07
ksetmsg  = $fe18
ksettmo  = $fe21
kmemtop  = $fe25
kmembot  = $fe34
kcint    = $ff5b
;-------------------------------
; vecteurs inscrits dans la rom
;-------------------------------
vcint    = $ff81  ;jmp $ff5b
vioinit  = $ff84  ;jmp $fda3
vramtas  = $ff87  ;jmp $fd50
vrestor  = $ff8a  ;jmp $fd15
vsetmsg  = $ff90  ;jmp $fe18
vsecond  = $ff93  ;jmp $edb9
vtksa    = $ff96  ;jmp $edc7
vmemtop  = $ff9c  ;jmp $fe25
vscnkey  = $ff9f  ;jmp $ea87
vsettmo  = $ffa2  ;jmp $fe21
vacptr   = $ffa5  ;jmp $ee13
vciout   = $ffa8  ;jmp $eddd
vuntlk   = $ffab  ;jmp $edef
vunlsn   = $ffae  ;jmp $edfe
vlisten  = $ffb1  ;jmp $ed0c
vtalk    = $ffb4  ;jmp $ed09
vreadst  = $ffb7  ;jmp $fe07
vsetlfs  = $ffba  ;jmp $fe00
vsetnam  = $ffbd  ;jmp $fdf9
vopen    = $ffc0  ;jmp ($031a)
vclose   = $ffc3  ;jmp ($031c)
vchkin   = $ffc6  ;jmp ($031e)
vchkout  = $ffc9  ;jmp ($0320)
vclrchn  = $ffcc  ;jmp ($0322)
vchrin   = $ffcf  ;jmp ($0324)
vchrout  = $ffd2  ;jmp ($0326)
vload    = $ffd5  ;jmp $f49e
vsave    = $ffd8  ;jmp $f5dd
vsettim  = $ffdb  ;jmp $f6e4
vrdtim   = $ffde  ;jmp $f6dd
vstop    = $ffe1  ;jmp ($0328)
vgetin   = $ffe4  ;jmp ($032a)
vclall   = $ffe7  ;jmp ($032c)
vudtim   = $ffea  ;jmp $f69b
vscreen  = $ffed  ;jmp $e505
vplot    = $fff0  ;jmp $e50a
viobase  = $fff3  ;jmp $e500
;--------------------
; vecteurs materiels
;--------------------
vnmi     = $fffa  ;$fe43
vreset   = $fffc  ;$fce2
irqbrk   = $fffe  ;$ff48
;-------------
; mes equates
;-------------
putch    = vchrout
eot      = $00
;---------------------------------------

