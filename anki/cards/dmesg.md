# The kernel log: printk, ring buffer, console

## printk
What is `printk`, and which side writes and which side reads the kernel log?
---
The kernel's own printf: the function kernel code (core, drivers, modules)
calls to log a message. Writing is all kernel side: each message gets a log
level and goes into the kernel log buffer. Reading is userspace: `dmesg`,
journald, a syslog daemon.

## levels
What are the eight printk log levels, and which way is "more severe"?
---
`0 emerg`, `1 alert`, `2 crit`, `3 err`, `4 warning`, `5 notice`, `6 info`,
`7 debug`. Lower number is more severe. In code: `KERN_ERR` prefixed to the
format string, or the helpers `pr_err()`, `pr_warn()`, `pr_info()`. A message
with no level gets `default_message_loglevel` (4 unless the kernel was built
otherwise). Same numbers and names as syslog and journal priorities.

## ring-buffer (medium)
Where do printk messages go, and how does userspace read them?
---
Into the kernel log buffer, a fixed-size ring in kernel memory (size set by
`log_buf_len=` at boot): when full, the oldest records are overwritten.
Readers, all userspace:

- `/dev/kmsg`: one record per read, each reader has its own position, nothing
  is consumed. `dmesg` uses it by default (since kernel 3.5), `dmesg -w`
  follows it. journald copies it into the journal, which `journalctl -k`
  shows (`_TRANSPORT=kernel`).
- `syslog(2)`: the older system call (`dmesg -S`).
- `/proc/kmsg`: a destructive read, each message given out once; old
  `klogd` used it.

Writing to `/dev/kmsg` also works: early userspace (systemd) logs that way.

## console-level (medium)
Which printk messages appear on the console (a VT or serial port)?
---
Only those more severe than `console_loglevel`: a message prints if its
level number is lower. `console_loglevel=4` shows levels 0 to 3 (emerg to
err). Set it with `loglevel=N` on the kernel command line, `quiet` (4 by
default), `debug` (10, everything), or `dmesg -n` at runtime.
`ignore_loglevel` prints everything. This filter is only for the console:
every message still goes into the ring buffer.

## proc-printk (medium)
What are the four numbers in `/proc/sys/kernel/printk` (`kernel.printk`)?
---
1. `console_loglevel`: messages more severe than this reach the console.
2. `default_message_loglevel`: level given to a printk with no level.
3. `minimum_console_loglevel`: the lowest value the first number may be set
   to.
4. `default_console_loglevel`: the boot default for the first number.

Only the first is the console threshold. Typical value: `4 4 1 7`.

## hidden-on-console (medium, react)
A VM boots with `loglevel=4`. The serial console never shows the `Kernel
command line:` line, but `journalctl -k` does. Why?
---
That line is logged at notice (5). `loglevel=4` only lets levels 0 to 3
through to the console; the ring buffer keeps every level, and journald copies
the buffer into the journal. NixOS adds `loglevel=4` itself:
`boot.consoleLogLevel` defaults to 4, and it also sets the `kernel.printk`
sysctl to it. To see everything on the console: a higher `loglevel=`,
`ignore_loglevel`, or `dmesg -n 8` once booted.

## sys-module-printk (hard)
`printk` can never be a module. Why is there a `/sys/module/printk`?
---
printk's code declares parameters with `module_param` (`time`,
`ignore_loglevel`, `console_suspend`, `always_kmsg_dump`). Built-in code with
a visible parameter gets a `/sys/module/<name>/parameters/` directory, named
after the source file's module name. Each parameter is set two ways: at boot
as `printk.time=1` on the command line, or at runtime by writing
`/sys/module/printk/parameters/time` (the kernel exposes it, root writes).

## restrict (medium, react)
`dmesg` as a normal user prints `read kernel buffer failed: Operation not
permitted`. Why?
---
The kernel refuses: `kernel.dmesg_restrict=1` limits reading the log to
processes with `CAP_SYSLOG`. Use `sudo dmesg`, or `journalctl -k` if your
user can read the system journal (groups `systemd-journal`, `adm` or `wheel`).
