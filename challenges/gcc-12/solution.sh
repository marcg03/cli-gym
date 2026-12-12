gcc -g -fsanitize=address -o fill fill.c
./fill 2>&1 | sed -n 's/.*AddressSanitizer: \([a-z-]*\).*/\1/p' | head -n 1 > out.txt
