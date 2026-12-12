# Answer: Let users delete only their own files

```sh
chmod 1777 drop
```

- The sticky bit (the extra leading 1, or `+t`) on a folder lets only a file's
  owner delete or rename it. `ls -l` shows a `t` at the end: `drwxrwxrwt`.
- That's how `/tmp` is set up.

**Remember:** `chmod 1777` (or `+t`) for a shared drop folder.
