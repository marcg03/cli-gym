eu-readelf -n core | awk '/rip:/ {print $4; exit}' > out.txt
