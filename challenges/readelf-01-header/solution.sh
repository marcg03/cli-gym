readelf -h agent | awk '/Entry point/ {print $4}' > out.txt
