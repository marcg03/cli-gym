# zstd

## what
What is zstd, and where does a Linux system use it?
---
Zstandard: a fast compressor (Facebook, 2016, RFC 8878) that beats gzip on
both speed and ratio, `.zst` files. Kernel modules (`.ko.zst`), initrds,
journald files, btrfs and squashfs compression, Nix binary caches and
Arch packages use it.

## dc
What do `-d` and `-c` do in `zstd -dc file.zst`?
---
`-d` decompresses, `-c` writes the result to stdout instead of a file next to
the input (`file`). Together they print the original content, like
`zstdcat` or `zcat`; nothing is counted.

## bytes-line (react)
`zstd -d file.zst` prints `file.zst : 3 bytes`. Is that the content?
---
No: it is zstd's progress report on stderr, the size it wrote. The content
went to `file`. It only shows on a terminal; `-q` silences it. With `-c`
the content goes to stdout and no report is printed.

## keeps-source
`zstd file` and `gzip file`: what happens to `file`?
---
zstd keeps it and writes `file.zst` beside it; gzip (and xz, bzip2) replace
it. `zstd --rm` deletes the source, `gzip -k` keeps it.

## test (medium)
What does `zstd -t file.zst` do, and what about `zstd -ct`?
---
Test: decode the whole file, check the stored checksum, discard the output.
Exit 0 if intact, 1 if damaged ("Data corruption detected", "premature
end"). `-t` wins over `-c`, so nothing reaches stdout; the line
`file.zst : N bytes` on stderr is the decompressed size. `zstd -l` only
reads headers and misses damage inside.

## levels (medium)
What are zstd's compression levels?
---
1 to 19, default 3; `--ultra -20` to `-22` for more, at a memory cost on both
sides; `--fast=N` for negative, faster levels. Decompression speed stays about
the same at every level.

## frames (medium)
`cat a.zst b.zst > c.zst`: is `c.zst` valid?
---
Yes: a zstd file is a sequence of frames, and decompressing it gives `a`
then `b`, as with gzip and xz. `zstd -l` lists the frames and the ratio.

## symlink (react)
`zstd -dc link.zst` prints "is a symbolic link, ignoring". Why?
---
zstd skips symlinked file arguments, even with `-c`. Read it on stdin
(`zstd -dc < link.zst`), force it with `-f`, or resolve it with `readlink -f`.
