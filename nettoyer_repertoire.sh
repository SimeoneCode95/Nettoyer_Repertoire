#!/bin/bash
X=1
for rep in $*
do
    cd "$rep"
    for fich in `ls -A`
    do
        if [`find $fich -iname "*pdf*"`]
        then
            X=0
        fi
        if [$X -eq 0]
        then
            if [ -e "../$fich"]
            then
                rm "$fich"
            fi
        fi
        if [ $X -eq 1 ]
        then
            if [ -e "../$fich"]
            then
                 cat "$fich" >> "../$fich"
            else
                mv -i "$fich" "../"
            fi 
        fi  
    done
     cd ../
     rmdir "$rep"
done
exit 0
