# Answer: Editor colors look washed out

```sh
echo "TERM=$TERM COLORTERM=$COLORTERM"     # COLORTERM is empty
export COLORTERM=truecolor
```

- Programs learn about 24-bit color from `COLORTERM`, which the terminal
  sets; most terminfo entries (`foot`, `xterm-256color`) don't say it.
  Without it, helix falls back to a 16-color theme.
- It gets lost on the way: ssh (unless `SendEnv`/`AcceptEnv` pass it), sudo,
  `env -i`, sandboxes. helix can also be told in its config:
  `[editor] true-color = true`.

**Remember:** washed-out colors: check `$COLORTERM`.
