# Answer: Find the running kernel's initrd

```sh
zstd -dc < "/boot/initramfs-$(uname -r).img" | cpio -t 2>/dev/null | grep -c '\.ko' > out.txt
```

- Distros keep one initrd per installed kernel in `/boot`, named after the
  kernel version, and `uname -r` is the running one. The newest installed
  kernel is often not the running one (an update waits for a reboot), and
  `initramfs-0-rescue-*.img` is a catch-all image with every driver.
- Names: Fedora and RHEL `/boot/initramfs-$(uname -r).img`, Debian and Ubuntu
  `/boot/initrd.img-$(uname -r)` (`/boot/initrd.img` links to the newest), Arch
  `/boot/initramfs-linux.img` (one per kernel package, not version).
- `lsinitrd` (dracut, installed here) lists the running kernel's image when
  given no file, and also handles the uncompressed microcode archive real
  Fedora images start with.
- NixOS has no such `/boot` names: the booted initrd is in the store, linked
  from `/run/booted-system/initrd`.

**Remember:** `/boot/initramfs-$(uname -r).img` (Fedora), `/boot/initrd.img-$(uname -r)` (Debian).
