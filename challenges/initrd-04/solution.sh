zstd -dc < "/boot/initramfs-$(uname -r).img" | cpio -t 2>/dev/null | grep -c '\.ko' > out.txt
