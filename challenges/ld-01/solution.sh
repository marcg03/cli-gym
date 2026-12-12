gcc -shared -fPIC -o fixed.so fixed.c
LD_PRELOAD=./fixed.so ./dice > out.txt
