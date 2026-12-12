# Answer: Find one name or another

```sh
find project -name '*.png' -o -name '*.jpg' > out.txt
```

- `-o` (or) matches when either test does.
- AND binds tighter than `-o`, so to combine an OR with another test, group it in
  escaped brackets: `find project -type f \( -name '*.png' -o -name '*.jpg' \)`.

**Remember:** `-o` means or; group with `\( \)`.
