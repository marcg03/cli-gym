# Answer: Look inside the initrd

```sh
file -L /run/booted-system/initrd      # Zstandard compressed data
zstd -dc /run/booted-system/initrd | cpio -t | grep '\.ko'
```

- The initrd is a compressed cpio archive: a small root filesystem the kernel
  starts first, with the modules and tools needed to find and unlock the real root
  (storage drivers, LVM, cryptsetup), then it switches to it.
- Other distros: `lsinitrd` (dracut), `lsinitramfs` (Debian), `lsinitcpio` (Arch).
  A missing storage driver in it means "cannot find root device" at boot.

**Remember:** initrd = compressed cpio: decompress, `cpio -t`.
