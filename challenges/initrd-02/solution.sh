n=$(cpio -t < initrd.img 2>&1 >/dev/null | cut -d' ' -f1)
dd if=initrd.img bs=512 skip="$n" status=none | zstd -dc | cpio -t > out.txt 2>/dev/null
