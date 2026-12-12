# Answer: Read a kernel call trace

```sh
dmesg | sed -n 's/.*RIP: [0-9a-f]*:\([a-zA-Z0-9_]*\)+.*/\1/p' | head -1 > out.txt
dmesg | grep -A20 'cut here'
```

```
------------[ cut here ]------------
ledger: 3 entries out of sync
WARNING: CPU: 0 PID: 401 at ledger.c:6 ledger_flush+0x15/0x20 [ledger]
Modules linked in: ledger(O) ...
CPU: 0 UID: 0 PID: 401 Comm: systemd-modules Tainted: G           O
RIP: 0010:ledger_flush+0x15/0x20 [ledger]
Call Trace:
 ledger_init+0x10/0x20 [ledger]
 do_one_initcall+0x...
```

- `RIP` is where it happened: function+offset/size [module]. The call trace below
  is who called it, newest first.
- A WARNING keeps running. An Oops ("BUG: unable to handle page fault") kills the
  process in the kernel, a panic stops the machine.
- `Tainted:` letters: `G` only GPL modules, `O` out-of-tree, `W` a warning
  happened, `P` proprietary (nvidia). Read them all with `cat /proc/sys/kernel/tainted`.

**Remember:** in a trace, `RIP:` names the function, `[name]` the module.
