timeout 3 strace -p "$(pgrep -x agent)" -e trace=openat 2>&1 | sed -n 's/.*openat([^"]*"\([^"]*\)".*/\1/p' | head -n 1 > out.txt
