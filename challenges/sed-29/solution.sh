sed -e ':a' -e '/\\$/N' -e 's/\\\n//' -e 'ta' build.sh > out.txt
