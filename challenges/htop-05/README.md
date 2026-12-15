# Answer: Open htop on your own processes

```sh
htop -u
```

- `-u USER` / `--user=USER` shows only that user's processes; with no name
  it takes your own user (the effective uid; `--help` says `$USER`). Inside
  htop, `u` opens a user list.

**Remember:** `htop -u` (you), `htop -u alice`.
