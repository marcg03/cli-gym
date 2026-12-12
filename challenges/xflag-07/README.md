# Answer: Copy found files into a folder with xargs

```sh
find art -name '*.png' -print0 | xargs -0 cp -t imgs
```

- xargs appends the names at the *end* of the command, but cp wants the target
  folder last. `cp -t DIR` (`--target-directory`) names the target first; `mv
  -t` and `ln -t` too.
- `-t` elsewhere: `sort -t,` separator, `ls -t` sort by time, `tar -t` list,
  `ssh -t` force a terminal, `xargs -t` print commands, `touch -t` a
  timestamp.

**Remember:** `cp -t DIR` takes the target first, for xargs.
