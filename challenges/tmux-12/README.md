# Answer: Type into every pane at once

```sh
tmux set -w -t fleet synchronize-panes on
```

- A window option (`-w`). Handy for running one command on several servers,
  one ssh per pane. Turn it `off` the same way.

**Remember:** `set -w synchronize-panes on`.
