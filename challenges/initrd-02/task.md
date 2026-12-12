`initrd.img` is a boot initrd made like many distros ship theirs: a small
archive with CPU microcode first, then the compressed main archive. Save the list
of files in the main archive to `out.txt`, as `cpio -t` prints them.
