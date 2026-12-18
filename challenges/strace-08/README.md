# Answer: Find who holds a process

```sh
grep TracerPid /proc/"$(pgrep -x worker)"/status    # TracerPid: 42
ps -o comm= -p 42 > out.txt                          # sentry
```

- A process can have only one tracer (kernel: `ptrace` attach fails with
  `EPERM` while another tracer holds it, whoever you are). So strace and gdb
  can't both attach, and a debugger left attached blocks the next one.
- `TracerPid` in `/proc/PID/status` names the tracer (0 = none). strace also
  says it: `Process N is already being traced by pid M`; gdb warns the same.
- The tracer here is not the parent (`supervisor`): tracing doesn't follow the
  process tree.

**Remember:** one tracer per process; `TracerPid` in `/proc/PID/status`.
