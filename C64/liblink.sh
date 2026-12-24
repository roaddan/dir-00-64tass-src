#!/usr/bin/bash
export C64SRCDIR="/Users/Locals/CBM/00-usbkey32go/dir-00-64tass-src/C64/sources"
export C64LIBDIR="/Users/Locals/CBM/00-usbkey32go/dir-00-64tass-src/C64/lib/libstd"
cd ${C64SRCDIR}

for I in $(find -type d -iname "64tass")
do
     echo ${I}
     rm ${I}/lib
     ln -s ${C64LIBDIR} ${I}/lib
     cp -f ${C64LIBDIR}/Makefile ${I}
     cp -f ${C64LIBDIR}/Makefile.linux ${I}
     cp -f ${C64LIBDIR}/Makefile.macos ${I}
     for S in template.asm local-code.asm local-constantes.asm local-english.asm local-francais.asm local-macros.asm local-variables.asm
     do
        if ! [ -f ${I}/${S} ]; then
            echo "File does not exist."
            cp -f ${C64SRCDIR}/00-template/${S} ${I}
        fi
     done
done


for I in $(find -type l -iname "lib")
do
     echo ${I}
     rm ${I}
     ln -s ${C64LIBDIR} ${I}
done

for I in $(find ${C64SRCDIR} -type d -iname "Makefile")
do
    echo ${I}
    cp -f ${C64LIBDIR}/Makefile ${I}
done

for I in $(find ${C64SRCDIR} -type f -iname "Makefile.linux")
do
    echo ${I}
    cp -f ${C64LIBDIR}/Makefile.linux ${I}
done

for I in $(find ${C64SRCDIR} -type f -iname "Makefile.macos")
do
    echo ${I}
    cp -f ${C64LIBDIR}/Makefile.macos ${I}
done

