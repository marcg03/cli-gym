# Answer: Stop one process by its arguments

```sh
pkill -f 'worker 4343'
```

- Without `-f`, the pattern is matched against the process name only
  (`worker`), so all three would go. `-f` matches the command line,
  arguments included. Check first with `pgrep -af 'worker 4343'`.

**Remember:** `pkill -f`: match the whole command line.
