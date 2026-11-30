strace -f -e trace=openat ./launcher 2>&1 | sed -n 's/.*openat(AT_FDCWD, "\(\/etc\/gym[^"]*\)".*/\1/p' > out.txt
