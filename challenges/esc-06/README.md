# Answer: Change the cursor shape

```sh
printf '\e[5 q'      # blinking bar
read -r note
printf '\e[0 q'      # default
```

- `ESC[N q` (DECSCUSR, a space before the q) sets the cursor: 1 or 2 block, 3
  or 4 underline, 5 or 6 bar, odd numbers blinking, 0 the default.
- Editors use it for insert mode. foot's own default is set in `[cursor]` of
  foot.ini.

**Remember:** `\e[5 q` bar, `\e[0 q` default.
