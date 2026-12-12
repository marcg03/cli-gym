# Answer: Read a process's environment

```sh
tr '\0' '\n' < /proc/$(pgrep -x hog)/environ | sed -n 's/^MODE=//p' > out.txt
tr '\0' '\n' < /proc/$(pgrep -x hog)/environ | grep '^MODE='
```

- `/proc/PID/` describes a running process: `environ` its environment,
  `cmdline` its arguments, `status` its state and memory, `fd/` its open files.
- Entries in `environ` and `cmdline` are separated by null bytes: tr makes them
  lines.

**Remember:** `/proc/PID/environ`, split at `\0`.
