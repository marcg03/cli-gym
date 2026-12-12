# Two archives in one file, like a distro initrd: early microcode, then main.
mkdir -p early/kernel/x86/microcode main/bin main/etc main/lib/modules/6.12.8/kernel/drivers/block main/lib/modules/6.12.8/kernel/drivers/md
printf 'microcode %04d\n' $(seq 200) > early/kernel/x86/microcode/GenuineIntel.bin
printf '#!/bin/sh\nexec switch_root /sysroot /sbin/init\n' > main/init
for f in bin/busybox etc/fstab etc/modules lib/modules/6.12.8/modules.dep \
  lib/modules/6.12.8/kernel/drivers/block/virtio_blk.ko.xz \
  lib/modules/6.12.8/kernel/drivers/md/dm-mod.ko.xz \
  lib/modules/6.12.8/kernel/drivers/md/dm-crypt.ko.xz; do echo "$f" > "main/$f"; done
# The same bytes every time: fixed times, no inode numbers.
find early main -exec touch -h -d @0 {} +
(cd early && find . | sort | cpio -o -H newc --quiet --reproducible) > initrd.img
(cd main && find . | sort | cpio -o -H newc --quiet --reproducible | zstd -q) >> initrd.img
rm -rf early main
