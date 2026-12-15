# Answer: Copy a folder exactly as it is

```sh
cp -a site backup
```

- `-a` = `-dR --preserve=all`: recursive, symlinks copied as symlinks, and
  mode, ownership, timestamps (and xattrs, ACLs where possible) kept.
- `-p` keeps mode, ownership and timestamps of plain files. Plain `cp -r`
  gives new files your umask's mode and the current time.

**Remember:** `cp -a`: archive mode.
