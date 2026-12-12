gcc -o tool tool.c && rm tool.c && patchelf --set-interpreter /lib64/ld-linux-x86-64.so.2 tool
