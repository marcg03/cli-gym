# Answer: Find every process with one exact name

```sh
ps -C worker -o pid= > out.txt
```

- `-C` selects by command name (comm, the executable's name), a comma list:
  `-C worker,nginx`. It ignores arguments, so `runner worker` stays out.
- `pgrep -x worker` does the same; `ps -e | grep worker` catches
  `worker-monitor` and any line mentioning worker.

**Remember:** `ps -C name`.
