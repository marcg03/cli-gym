# Answer: zstd ignores a link

```sh
zstd -dc < latest.log.zst > out.txt
```

- `latest.log.zst` is a symlink, and zstd refuses symlinked file arguments,
  even with `-c` ("is a symbolic link, ignoring"). On stdin it just sees data.
- `-f` also forces it, and `zstd -dc "$(readlink -f latest.log.zst)"` names the
  real file. `gzip -dc` and `xz -dc` follow the link.

**Remember:** zstd skips symlinks: feed it on stdin, or `-f`.
