# Answer: Use the alternate screen

```sh
tput smcup
cat notes.txt
sleep 2
tput rmcup
```

- `smcup` switches to the alternate screen (in foot and xterm, `ESC[?1049h`,
  which also saves the cursor); `rmcup` switches back.
- The alternate screen has no scrollback: what a full-screen program draws
  there is gone when it exits.

**Remember:** `tput smcup` in, `tput rmcup` out.
