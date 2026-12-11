# Answer: Make a newc cpio archive

```sh
find src | cpio -o -H newc > src.cpio
```

- `-o` (copy-out) reads the file names to pack on stdin, so `find` chooses
  them, and writes the archive to stdout.
- `-H newc` is the SVR4 format the kernel unpacks for an initramfs. GNU cpio's
  default, `bin`, is an old format it can't read.
- With names that may hold newlines: `find src -print0 | cpio -o0 -H newc`.

**Remember:** `find dir | cpio -o -H newc > a.cpio`.
