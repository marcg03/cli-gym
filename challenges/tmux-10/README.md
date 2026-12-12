# Answer: Wait for a command in another session

```sh
tmux send-keys -t job '/tmp/migrate.sh; tmux wait-for -S migrated' Enter
tmux wait-for migrated
echo done > out.txt
```

- `wait-for NAME` blocks until someone runs `wait-for -S NAME`: a way for
  scripts to wait on work typed into a pane.

**Remember:** `tmux wait-for name` / `wait-for -S name`.
