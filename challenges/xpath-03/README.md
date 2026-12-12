# Answer: Copy symbolic links as real files

```sh
cp -rL conf backup
```

- `cp -r` copies a symbolic link as a link (here a broken one: `../shared` from
  `backup/`). `-L` follows links and copies what they point to; `-P` never
  follows; `-H` follows only links named on the command line.
- The same letters mean the same in find (`-L`, `-P`, `-H`) and du. `rsync -L`
  (`--copy-links`) dereferences; `rsync -a` keeps links. `tar -h` dereferences.

**Remember:** `cp -rL` copies what links point to (`-P` keeps links, `-H` follows args only).
