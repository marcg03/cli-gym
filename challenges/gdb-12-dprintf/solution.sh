gdb -q -batch -ex 'dprintf charge,"%d\n",cents' -ex run ./shop 2>/dev/null | grep -x '[0-9]*' > out.txt
