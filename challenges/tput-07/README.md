# Answer: Hide the cursor

```sh
tput civis      # before the loop
tput cnorm      # after it
```

- `civis` makes the cursor invisible, `cnorm` brings back the normal one.
- Add `trap 'tput cnorm' EXIT` so Ctrl-C doesn't leave the cursor hidden.

**Remember:** `tput civis`, `tput cnorm`.
