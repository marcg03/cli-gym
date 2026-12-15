# Answer: Edit a file through its symlink

```sh
sed -i --follow-symlinks 's/^level=info$/level=debug/' current.conf
```

- `sed -i` writes a new file and renames it over the name you gave: on a
  symlink, the link is replaced by a plain file and the target stays as it
  was. `--follow-symlinks` edits the target instead.
- The same rename breaks hard links: the other names keep the old content.

**Remember:** `sed -i --follow-symlinks`.
