# Answer: Delete a folder

```sh
rm -r cache
```

- Without `-r`, rm refuses folders. `-f` never asks and ignores missing files.
  `rmdir` removes only empty folders.
- There's no undo. Check with `ls` first.

**Remember:** `rm -r` for folders.
