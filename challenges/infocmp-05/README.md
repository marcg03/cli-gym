# Answer: Show long capability names

```sh
infocmp -L foot > out.txt
```

- `-L` uses the C variable names (`auto_right_margin`, `max_colors`,
  `cursor_address`); the short names are what `tput` and `.ti` files use.
  `man terminfo` maps one to the other.

**Remember:** `infocmp -L` for long names.
