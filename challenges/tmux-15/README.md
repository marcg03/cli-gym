# Answer: Attach to a session, creating it if needed

```sh
tmux new -A -s main
```

- `-A` makes new-session attach if the session exists: one command for a shell
  alias or an ssh `RemoteCommand`. `tmux a` attaches to the last session.

**Remember:** `tmux new -A -s name`.
