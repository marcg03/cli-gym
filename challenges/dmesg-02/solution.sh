dmesg | sed -n 's/.*Killed process [0-9]* (\([^)]*\)).*/\1/p' | tail -n 1 > out.txt
