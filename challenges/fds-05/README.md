# Answer: List the second archive of a stream

```sh
cpio -t > /dev/null        # reads the first archive, and stops at its end
zstd -dc | cpio -t         # the same stdin, from the next byte on
```

- Both lines inherit the script's standard input: one open pipe. What the first
  `cpio` reads is gone from it, so `zstd` starts at the byte after. Nobody has to
  know the first archive's size.
- It works because `cpio` reads in 512-byte blocks and stops right after the block
  holding its end marker (`TRAILER!!!`). That is a choice of the program
  (userspace). The kernel only hands out the next bytes to whoever asks.
- The other way round fails: `zstd` and `gzip` read until the end of the input, so
  after them nothing is left for the next program.
- With a file, `{ cpio -t > /dev/null; zstd -dc | cpio -t; } < laptop.img` does the
  same: the position is kept in the open file, which both programs share.
- NixOS pads the first archive of its initrd with zeros to 4 KiB. There `zstd`
  lands on zeros and says "unsupported format".

**Remember:** `{ a; b; } < input`: `b` continues where `a` stopped reading, if `a` doesn't read too far.
