# Answer: Skip a folder in one place only

```sh
rg -n -g '!/build' version > out.txt
```

- A slash at the start ties the glob to the current folder. It does not mean the
  root of the disk.
- `-g '!build'` has no slash, so it would skip `tools/build` too.
- `!build/**` also works here: a slash in the middle ties the glob the same way.

**Remember:** `-g '!/name'` skips only the one in the current folder.
