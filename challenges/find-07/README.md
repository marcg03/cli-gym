# Answer: Find empty files

```sh
find project -type f -empty > out.txt
```

- `-empty` matches files of 0 bytes, and also folders with nothing in them, such
  as `project/build/out`.
- `-type f` keeps regular files only.

**Remember:** `-empty` finds empty files and folders: add `-type f` for files.
