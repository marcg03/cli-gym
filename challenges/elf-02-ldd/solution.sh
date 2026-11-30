ldd report | awk '$1 == "libc.so.6" { print $3 }' > out.txt
