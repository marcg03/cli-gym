# Answer: Take a snapshot that shares unchanged files

```sh
rsync -a --link-dest=../snap1 site/ snap2/
```

- For each file identical (size, time, mode...) in DIR, rsync makes a hard
  link instead of a copy, so every snapshot looks complete but only changes
  use space. DIR is relative to the destination. This is how rsnapshot and
  Time Machine-style backups work.

**Remember:** `--link-dest=DIR`: hard-link unchanged files from DIR.
