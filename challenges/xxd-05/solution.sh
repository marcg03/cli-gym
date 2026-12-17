printf '%d\n' 0x$(xxd -e -s 8 -l 4 events.dat | awk '{print $2}') > out.txt
