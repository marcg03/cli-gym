readelf -d agent | sed -n 's/.*Shared library: \[\(.*\)\]/\1/p' > out.txt
