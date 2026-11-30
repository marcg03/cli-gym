# Answer: Make new files inherit a folder's group

```sh
chmod g+s team
```

- With setgid on a folder, new files get the folder's group instead of the
  creator's main group. Useful for shared project folders.
- `ls -l` shows an `s` in the group's x place: `drwxr-sr-x`.
- On a program, setuid (`u+s`) runs it as its owner, like `passwd`.

**Remember:** `chmod g+s dir` for shared group folders.
