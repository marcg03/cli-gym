A boot image is two archives back to back: an uncompressed cpio archive, then,
starting at the very next byte, a zstd-compressed cpio archive. The size of the
first one differs from image to image.

Complete `list.sh`: it gets an image on standard input and prints the paths in
its second archive, one per line, in archive order, and nothing else on standard
output. The image arrives through a pipe, so it can be read only once, and the
script must not write any file. Try it with:

    cat laptop.img | ./list.sh
    cat server.img | ./list.sh
