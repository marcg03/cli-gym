# Answer: Choose the pager for man

In `~/.bashrc`:

```sh
export MANPAGER='less -i'
```

- man uses `MANPAGER`, then `PAGER`, then `less`. `PAGER` would change git,
  journalctl and others too.
- `man -P 'less -i' ls` sets it for one command.

**Remember:** `MANPAGER`.
