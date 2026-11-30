dmesg | sed -n 's/.*Killed process \([0-9]*\).*/\1/p' | tail -1 > out.txt
