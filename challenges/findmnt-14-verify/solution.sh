findmnt --verify 2>&1 | awk '/^\// { t = $1 } /ext5/ { print t; exit }' > out.txt
