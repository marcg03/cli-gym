objdump -T report | grep -o 'GLIBC_[0-9.]*' | sort -uV | tail -1 > out.txt
