gdb -q -batch -ex 'p ((long)$_siginfo._sifields._sigfault.si_addr - ((long)$rcx - 4 * (long)$rsi)) / 4' ./sums core 2>/dev/null | sed -n 's/^\$1 = //p' > out.txt
