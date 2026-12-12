dmesg | sed -n 's/.*RIP: [0-9a-f]*:\([a-zA-Z0-9_]*\)+.*/\1/p' | head -1 > out.txt
