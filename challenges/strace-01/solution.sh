strace -e trace=openat ./orbit 2>&1 | grep -o '"/etc/orbit[^"]*"' | tr -d '"' > out.txt
