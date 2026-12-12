# Answer: Find only folders

```sh
find project -type d > out.txt
```

- `-type d` keeps folders (directories), `-type f` plain files, `-type l` symbolic
  links.

**Remember:** `-type d` for folders, `-type f` for files.
