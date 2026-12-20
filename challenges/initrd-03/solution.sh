lsinitrd /run/booted-system/initrd 2>/dev/null | awk '$9 == "init" && $10 == "->" { print $11 }' | xargs basename > out.txt
