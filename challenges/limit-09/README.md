# Answer: Leave a limited job running without your terminal

```sh
systemd-run -u backup --same-dir -p MemoryMax=200M ./backup.sh
```

- systemd starts it as a service, so it has nothing to do with your terminal. The output:
  `journalctl -u backup`.
- A service starts in `/`. `--same-dir` (`-d`) starts it in your current folder.
- `-E NAME` would copy a variable from your shell.

**Remember:** keep it in your terminal: `--scope`. Let go of it: no `--scope`.
