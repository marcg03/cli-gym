# Answer: Pass modified keys through tmux

```sh
tmux set -s extended-keys on
```

- With `on`, tmux reports modified keys unambiguously to programs that turn
  the feature on (`always`: to every program); `extended-keys-format` picks
  xterm's or the kitty-style CSI u encoding.
- The outer terminal must send them too: foot does with the kitty keyboard
  protocol.

**Remember:** `set -s extended-keys on`.
