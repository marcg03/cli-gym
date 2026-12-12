ltrace -e strcmp ./gate guess 2>&1 | sed -n 's/.*strcmp("guess", "\([^"]*\)").*/\1/p' > out.txt
