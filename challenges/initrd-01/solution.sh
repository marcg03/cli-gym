zstd -dc < /run/booted-system/initrd | cpio -t 2>/dev/null | grep -c '\.ko' > out.txt
