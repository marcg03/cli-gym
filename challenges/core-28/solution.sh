c=$(gdb -q -batch -ex 'p $_siginfo.si_code' ./label core 2>/dev/null | sed -n 's/^\$1 = //p')
case $c in 1) echo SEGV_MAPERR ;; 2) echo SEGV_ACCERR ;; esac > out.txt
