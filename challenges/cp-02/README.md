# Answer: Copy several files into a folder

```sh
cp *.conf saved/
```

- With more than two arguments the last one must be a folder: everything before
  it is copied into it. The trailing `/` makes the mistake of a missing folder
  an error instead of a rename.

**Remember:** `cp files... folder/`.
