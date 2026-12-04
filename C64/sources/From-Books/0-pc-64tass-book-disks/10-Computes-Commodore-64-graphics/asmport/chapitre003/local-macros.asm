incadr16       .macro ptr
               #ldzp1data \ptr
               jsr   inczp1
               #stzp1data \ptr

               .endm