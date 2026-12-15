# Answer: Rename a folder onto an empty one

```sh
mv -T build release
```

- When the target is an existing folder, mv moves the source into it. `-T`
  (`--no-target-directory`) renames onto it instead; that only works if the
  target folder is empty.
- `-t DIR` is the opposite: name the target folder first (`xargs mv -t
  dir`).

**Remember:** `mv -T`: treat the target as a name, never as a folder to move into.
