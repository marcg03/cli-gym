# Answer: Look inside the initrd

```sh
lsinitrd /run/booted-system/initrd | grep -c '\.ko' > out.txt
```

- NixOS keeps the initrd in the store, not under a fixed `/boot` name:
  `/run/booted-system` links to the system that booted, and its `initrd` to the
  image. `/run/current-system/initrd` can be newer, after a rebuild without a
  reboot. Other distros keep it in `/boot`, named after `uname -r`.
- The file is several cpio archives back to back. With CPU microcode updates
  on (any real Intel or AMD machine), the first is an uncompressed archive
  holding only `kernel/x86/microcode/GenuineIntel.bin`, so `file` says "ASCII
  cpio archive" and `cpio -t` lists that one file and stops. The kernel unpacks
  every archive in turn; the compressed main one holds the modules.
- `lsinitrd` (dracut) and `3cpio -t` walk all the archives. By hand:
  `3cpio -e --raw` prints where each archive starts, and `tail -c +$((OFF+1))`
  from the zstd one, piped to `zstd -dc | cpio -t`. NixOS pads the early
  archive with zeros to 4 KiB, so skipping cpio's block count lands on zeros.
- On NixOS, `lsinitrd` first prints `cd: /lib/modules: No such file or
  directory` on stderr. It is harmless: before reading its arguments it guesses
  a kernel version (used only to find an image when you give none) from
  `systemd-detect-virt` and `uname -r`, but the NixOS wrapper sets a PATH
  without systemd, so it falls back to `ls /lib/modules`, which NixOS doesn't
  have (modules live under `/run/booted-system/kernel-modules`). `-k $(uname -r)`
  skips the guess; `2>/dev/null` hides it.
- Without microcode, the file is just the zstd archive: `zstd -dc <` (zstd
  ignores the symlink as a file argument), then `cpio -t`.

**Remember:** `cpio -t` lists only the first archive (microcode): `lsinitrd` or `3cpio -t` list them all.
