readelf -l agent | sed -n 's/.*interpreter: \(.*\)\]/\1/p' > out.txt
