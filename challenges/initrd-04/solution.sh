lsinitrd "/boot/initramfs-$(uname -r).img" 2>/dev/null | grep -c '\.ko' > out.txt
