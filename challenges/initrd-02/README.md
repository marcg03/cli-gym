# Answer: List the main archive of an initrd

```sh
cpio -t < initrd.img                  # only the microcode archive, then "8 blocks"
dd if=initrd.img bs=512 skip=8 status=none | zstd -dc | cpio -t > out.txt
# or: (cpio -t >/dev/null; zstd -dc | cpio -t > out.txt) < initrd.img
```

- Kernel: at boot it unpacks archive after archive from the initrd, each
  compressed or not, into rootfs; the microcode one comes first and
  uncompressed so the CPU can be patched very early.
- Userspace: `cpio` stops at the first archive's end marker (`TRAILER!!!`) and
  says how many 512-byte blocks it read. Skip those (`dd skip=`), and the rest
  is the zstd-compressed main archive.
- NixOS pads the early archive with zeros to 4 KiB, so there the block count
  lands on zeros and zstd says "unsupported format": start at the zstd magic
  instead (`3cpio -e --raw` prints each archive's byte offset).
- `file` only sees the first archive too. Tools that know: `lsinitrd`
  (dracut), `unmkinitramfs` (Debian), `3cpio`.

**Remember:** initrd = several cpio archives: `cpio -t` shows only the first.
