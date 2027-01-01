# Answer: Fix a tmux session that is only limited on some days

```sh
systemd-run --user --scope --slice=builds.slice tmux -L builds new-session -d -s build ./build.sh
```

- tmux: the `tmux` command is only a client. If a server already runs, it asks that one to
  make the session, and the server starts the build, in the server's slice.
- systemd: limited what it was given, the client, which was done at once.
- `-L builds` uses a server of its own. None runs there yet, so the command starts it, in the
  limited slice. From then on: `tmux -L builds attach`.
- The same goes for other programs with a server behind them, such as `docker run` or
  `emacsclient`: the limit has to be on what the server starts.

**Remember:** a limit follows who starts the process, not who asks for it.
