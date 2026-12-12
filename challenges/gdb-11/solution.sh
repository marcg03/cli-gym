gdb -q -batch -p "$(pgrep -x waiter)" -ex 'set var ready = 1' -ex detach >/dev/null 2>&1
sleep 2
