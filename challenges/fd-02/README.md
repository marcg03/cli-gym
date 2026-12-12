# Answer: Find files by extension

```sh
fd -e js -I > out.txt
```

- `-e EXT` matches the extension. `-I` (`--no-ignore`) includes ignored files,
  `-H` hidden ones.

**Remember:** `-e ext`, `-H` hidden, `-I` ignored.
