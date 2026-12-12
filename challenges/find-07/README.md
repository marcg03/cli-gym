# Answer: Find empty files

```sh
find project -empty > out.txt
```

- `-empty` matches files of 0 bytes, and folders with nothing in them. Add
  `-type f` for files only.

**Remember:** `-empty` finds empty files and folders.
