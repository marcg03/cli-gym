gdb -q -batch -ex run -ex bt ./walk 2>/dev/null | sed -n 's/^#0 .* in \([a-z_]*\) .*/\1/p' > out.txt
