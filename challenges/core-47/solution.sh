a=$(gdb -q -batch -ex 'p/d (long)$_siginfo._sifields._sigfault.si_addr' ./orders core 2>/dev/null | sed -n 's/^\$1 = //p')
printf '#include "orders.h"\nstruct customer c; struct product p; struct order o;\n' > /tmp/t.c
gcc -g -c -I. -o /tmp/t.o /tmp/t.c
gdb -q -batch -ex 'ptype/o struct customer' -ex 'ptype/o struct product' /tmp/t.o 2>/dev/null |
    awk -v a=$a '/^\/\* *[0-9]+ / {split($0, f, /[\/*| ]+/); if (f[2] == a) print $NF}' | tr -d ';' | head -1 > out.txt
