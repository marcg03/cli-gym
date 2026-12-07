# Answer: Tell tmux the terminal does 24-bit color

```sh
tmux set -as terminal-features ',foot:RGB'
```

- `terminal-features` is a list of `pattern:feature:feature` entries matched
  against the outer terminal's TERM; `-a` appends instead of replacing.
- tmux also detects RGB from `COLORTERM=truecolor` and from foot's reply to its
  version query, so this matters when those are lost (ssh, sudo, old tmux).
  Older configs say `set -ga terminal-overrides ',*:Tc'`.

**Remember:** `terminal-features ',TERM:RGB'`.
