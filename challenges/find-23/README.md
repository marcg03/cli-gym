# Answer: Combine OR with an action

```sh
find src \( -name '*.c' -o -name '*.h' \) -exec cp {} backup/ \;
```

- Without the parentheses, AND binds tighter than OR: `-name '*.c' -o -name
  '*.h' -exec ...` runs the copy only for `.h` files. Escape the parentheses
  for the shell.

**Remember:** group `-o` with `\( \)` before actions.
