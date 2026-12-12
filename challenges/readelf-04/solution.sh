readelf -SW add.o | sed -n 's/^ *\[ *[0-9]*\] \([^ ]*\).*/\1/p' | grep -v '^NULL$' > out.txt
