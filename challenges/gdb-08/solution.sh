gdb -q -batch -ex 'break decode' -ex run -ex finish -ex 'x/s buf' ./vault 2>/dev/null | sed -n 's/.*<buf>:[[:space:]]*"\(.*\)"$/\1/p' > out.txt
