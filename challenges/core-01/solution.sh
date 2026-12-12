gdb -q -batch ./calc core 2>/dev/null | sed -n 's/^Program terminated with signal \([A-Z]*\),.*/\1/p' > out.txt
