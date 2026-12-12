# Answer: Type into a session from a script

```sh
tmux send-keys -t app 'echo started > /tmp/app.log' Enter
```

- send-keys types into a pane as if from the keyboard; `Enter` (or `C-m`) is a
  key name, `C-c` interrupts. `-t session:window.pane` picks the target.

**Remember:** `tmux send-keys -t target 'cmd' Enter`.
