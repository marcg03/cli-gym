# Answer: Look inside the initrd

```sh
zstd -dc < /run/booted-system/initrd | cpio -t 2>/dev/null | grep -c '\.ko' > out.txt
```

- `file -L /run/booted-system/initrd` tells the compression first (here
  "Zstandard compressed data"); drop `-c` from the grep to see the module paths.

- The initrd is a compressed cpio archive: a small root filesystem the kernel
  starts first, with the modules and tools needed to find and unlock the real root
  (storage drivers, LVM, cryptsetup), then it switches to it.
- `/run/booted-system/initrd` is a symlink, and zstd skips symlinks given as
  file arguments ("is a symbolic link, ignoring"), even with `-c`. Feed it on
  stdin (`<`), or force it with `-f`.
- Other distros: `lsinitrd` (dracut), `lsinitramfs` (Debian), `lsinitcpio` (Arch).
  A missing storage driver in it means "cannot find root device" at boot.

**Remember:** initrd = compressed cpio: decompress, `cpio -t`.
