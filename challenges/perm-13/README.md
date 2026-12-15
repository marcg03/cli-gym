# Answer: Make a tree readable without making files executable

```sh
chmod -R go+rX site
```

- Capital `X` adds execute only to folders and to files that already have
  an execute bit somewhere. `chmod -R go+rx` would make every file
  executable.

**Remember:** `X`: execute only for folders (or files already executable by someone).
