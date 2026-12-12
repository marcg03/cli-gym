gdb -q -batch -ex 'symbol-file walk.debug' -ex bt ./walk core 2>/dev/null | grep '^#0' | tail -1 | sed 's/ in / /' | awk '{print $3}' > out.txt
