# Answer: Copy a folder

```sh
cp -r site backup
```

- Without `-r`, cp skips folders: `cp: -r not specified; omitting directory`.
- If `backup` already exists, the copy goes inside it as `backup/site`.
- `-a` (archive) also keeps permissions, owners, times and links.

**Remember:** `cp -r` for folders, `cp -a` to keep everything.
