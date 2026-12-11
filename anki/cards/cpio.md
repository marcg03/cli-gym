# cpio

## what
What is cpio, and where does Linux still use it?
---
An archive format and tool older than tar, from Unix in the 1970s. The kernel
unpacks the initramfs from a cpio archive (`newc` format), and RPM packages
carry their files as a cpio payload.

## stdin
How does cpio take its input, unlike tar?
---
All on stdin: copy-out (`-o`) reads the list of file names to pack, and
copy-in (`-i`) and list (`-t`) read the archive. Arguments to `-i`/`-t` are
patterns, so `cpio -t a.cpio` waits on the terminal. `-F file` names the
archive instead.

## modes
What are cpio's three modes?
---
`-o` copy-out: pack names from stdin into an archive on stdout. `-i`
copy-in: unpack from stdin. `-p` pass-through: copy the named files into a
folder, like `cp -a` driven by `find`.

## blocks
cpio prints "128459 blocks" when it finishes. What is that, and where does it go?
---
cpio's own report of how much it copied, in 512-byte blocks (128459 blocks is
about 63 MiB uncompressed). It goes to stderr, so it never lands in a pipe or
a `>` file. `--quiet` turns it off.

## newc (medium)
Which cpio format does the kernel read for an initramfs?
---
`newc` (SVR4, `-H newc`), with 8-hex-digit header fields and `070701` magic.
`crc` is the same with a checksum. GNU cpio defaults to the old `bin` format,
which the kernel rejects.

## concat-initrd (hard)
An initrd starts with an uncompressed cpio archive, then a compressed one. What
does `cpio -t` show, and how do you see all of it?
---
Only the first archive: cpio stops at its `TRAILER!!!` entry. The kernel reads
archives one after another (CPU microcode usually comes first, uncompressed).
dracut's `lsinitrd`, Debian's `unmkinitramfs` or `3cpio` walk every part;
by hand, skip the first archive and decompress the rest.
