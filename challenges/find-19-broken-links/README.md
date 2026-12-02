# Answer: Find broken symlinks

```sh
find deploy -xtype l > out.txt
```

- `-type l` matches every symlink. `-xtype l` checks the type *after*
  following the link, and a link still being "a link" means it points nowhere.

**Remember:** `-xtype l` = broken links.
