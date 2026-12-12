# Answer: Copy to the clipboard from anywhere

```sh
printf '\e]52;c;%s\a' "$(printf %s "$1" | base64 -w0)"
```

- OSC 52 carries the text in base64; `c` selects the clipboard (`p` the
  primary selection). The terminal on your desk decodes it, wherever the
  program runs.
- Inside tmux it needs `set -s set-clipboard on`; foot allows it by default
  (`[security] osc52`).

**Remember:** `\e]52;c;BASE64\a`.
