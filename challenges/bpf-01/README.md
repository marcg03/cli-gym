# Answer: Catch who opens a file

```sh
bpftrace -e 'tracepoint:syscalls:sys_enter_openat
  /str(args.filename) == "/etc/gym/token"/ { printf("%d %s\n", pid, comm); }'
echo <PID> > out.txt      # the PID it prints
```

- `lsof` only sees files open right now, and this one is open for a moment.
  eBPF runs a small program in the kernel at each event, so nothing is missed.
- bpftrace one-liners: probe `/filter/ { action }`. `bpftrace -l 'tracepoint:syscalls:*open*'`
  lists probes. `opensnoop` (bcc) does this one ready-made.

**Remember:** catch a short event: `bpftrace -e 'tracepoint:... /filter/ { printf }'`.
