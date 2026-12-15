gdb -q -batch -ex 'frame 0' -ex 'p j->owner->name' ./jobs core 2>/dev/null | sed -n 's/^\$1 = "\([a-z]*\).*/\1/p' > out.txt
