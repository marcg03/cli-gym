"$(readelf -l report | sed -n 's/.*interpreter: \(.*\)]/\1/p')" ./report > out.txt
