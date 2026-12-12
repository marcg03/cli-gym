# Answer: Let programs in tmux copy to the clipboard

```sh
tmux set -s set-clipboard on
```

- `set-clipboard`: `on` accepts OSC 52 from programs (a remote vim or helix
  copying) and forwards it to the outer terminal; `external` (the default)
  only lets tmux's own copy mode send it; `off` neither.
- The outer terminal must allow it too (foot does by default).

**Remember:** `set -s set-clipboard on`.
