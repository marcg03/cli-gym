gdb -q -batch -ex 'break score' -ex run -ex finish ./rank 2>/dev/null | sed -n 's/^Value returned is \$[0-9]* = //p' > out.txt
