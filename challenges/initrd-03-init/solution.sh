zstd -dc < /run/booted-system/initrd | cpio -tv 2>/dev/null | awk '($9 == "init" || $9 == "./init") && $10 == "->" { print $11 }' | xargs basename > out.txt
