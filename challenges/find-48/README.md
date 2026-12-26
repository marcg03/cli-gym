# Answer: Show where symlinks point

```sh
find etc -type l -printf '%p -> %l\n' > out.txt
```

- `%l` is the text stored in the link, whether or not the target exists. It is
  empty for anything that isn't a symlink.
- `%Y` gives the type of the target, `N` if there is none.

**Remember:** `%l` is a symlink's target.
