gdb -q -batch -p "$(pgrep -x archivist)" -ex 'call dump_state()' -ex detach >/dev/null 2>&1
