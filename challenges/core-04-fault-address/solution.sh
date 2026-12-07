gdb -q -batch -ex 'print $_siginfo._sifields._sigfault.si_addr' ./stock core 2>/dev/null | sed -n 's/^\$1 = (void \*) //p' > out.txt
