gdb -q -batch -ex 'thread apply all bt' ./pool core 2>/dev/null | grep 'at pool\.c' | sed 's/.* in //; s/ (.*//' | sort -u > out.txt
