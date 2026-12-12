# Answer: List a folder's direct entries

```sh
find proj -mindepth 1 -maxdepth 1 > out.txt
```

- `-mindepth 1` drops the starting point itself (depth 0); `-maxdepth 1` stops
  below. Unlike `ls`, it includes hidden entries and prints full paths.

**Remember:** `-mindepth 1 -maxdepth 1`.
