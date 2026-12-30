# Two boot images: an uncompressed cpio archive (its size differs), then a
# zstd-compressed one. The same bytes every time: fixed times, no inode numbers.
pack() { (cd "$1" && find . -exec touch -h -d @0 {} + && find . | sort | cpio -o -H newc --quiet --reproducible); }
image() { # name, microcode lines, driver
  mkdir -p early/kernel/x86/microcode main/bin main/lib/modules
  printf 'microcode %04d\n' $(seq "$2") > early/kernel/x86/microcode/GenuineIntel.bin
  echo '#!/bin/sh' > main/init
  echo busybox > main/bin/busybox
  echo "$3" > "main/lib/modules/$3.ko"
  { pack early; pack main | zstd -q; } > "$1"
  rm -rf early main
}
image laptop.img 200 nvme
image server.img 3000 megaraid_sas
