readelf -d lib/libzip.so.3.1 | sed -n 's/.*Library soname: \[\(.*\)\]/\1/p' > out.txt
