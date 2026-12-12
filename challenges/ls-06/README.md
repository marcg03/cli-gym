# Answer: Mark folders and links

```sh
ls -F box > out.txt
```

- `-F` adds `/` to folders, `@` to symbolic links, `*` to executables, `|` to
  pipes. Shells often alias ls to show this with colors.

**Remember:** `ls -F` marks the kind.
