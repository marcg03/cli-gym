# Answer: List a tree with the type of each entry

```sh
find box -printf '%y %p\n' > out.txt
```

- `%y` prints the same letters that `-type` takes.
- `%Y` follows symlinks: the type of what the link points to.

**Remember:** `%y` prints the type letter.
