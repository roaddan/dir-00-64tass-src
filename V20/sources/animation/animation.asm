;-----------------------------------------------------------
Version        =     "20261205-000000" 
;-----------------------------------------------------------
               .include    "e-v20-bashead-ex.asm"
               .include    "l-v20-bashead-ex.asm"
               .include    "strings-fr.asm"
;-----------------------------------------------------------
main           .block   
               #outcar     locase
               ;#scrcolors border, fond, char
               #scrcolors  vbleup, vnoir, vbleu
               #outcar     revson
               #color      vvert
               #printxy    string3
               #color      vmauve               
               #printxy    string1
               #outcar     revsoff
               #locate     0,1
               ldx   #$00
               ldy   #$10
;               #color      vvert               
;               #printxy    string2
;               #color      vvert               
;               #printxy    string5
;               #color      vvert               
;               #printxy    string6
;               #color v    bleu             
;               #printxy    string4
;               #color      vrouge              
;               #printxy    string7
;               #color      vjaune              
;               #printxy    string8
               ldy #8
               lda #$00
               ldx #$00
               #outcar     $0d
               #outcar     29
               #outcar     29
               #color      vvert               
loop           jsr   pushregs
               jsr   fiaxtf1
               #outcar     $0d
               #outcar     145
               #outcar     29
               #outcar     29
               jsr   popregs
               inx
               bne   loop  
               adc   #$01
               bcc   loop
               jsr   getkey
out            #outcar     upcase
               #couleursv20
               lda   #147
               jsr   $ffd2
               rts 
               .bend

;------------------------------------------------------------------------------
; Variables locales.
;------------------------------------------------------------------------------
count          .byte XVAL
tstval         .byte XCPX
result         .byte 0
row            .byte 0
lin            .byte 0
adresse        .word $1234     
     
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

