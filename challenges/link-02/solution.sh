for f in bin/*; do readelf -lW "$f" | grep -q INTERP || basename "$f"; done | sort > out.txt
