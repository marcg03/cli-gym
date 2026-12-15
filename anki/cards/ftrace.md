# ftrace

## tracefs
What is `/sys/kernel/tracing`?
---
`tracefs`, a virtual filesystem (like `/proc` and `/sys`): nothing is on
disk, every file is a control of ftrace, the tracer built into the kernel.
Read a file to see state, write a value into it to change what the kernel
does. Files are root only (mode 0640). On older systems it's at
`/sys/kernel/debug/tracing`; mounting debugfs still mounts the same tracefs
there. Kernel side; no tool is needed.

## tracepoint
What is a trace event (tracepoint)?
---
A fixed hook compiled into kernel code at an interesting spot, with named
fields, e.g. `sched_process_exec` (a program was exec'd) or
`sched_switch`. Events are grouped by subsystem (`sched`, `syscalls`,
`block`, `net`...); `available_events` lists them as `group:event`. When
enabled, each hit writes one line into the trace buffer.

## tracepoint-cost (medium)
Are tracepoints on by default, and what do they cost when off?
---
Off (`enable` reads 0). An off tracepoint costs almost nothing: it sits
behind a static key, a jump the kernel patches into a no-op, so the hot
path doesn't even test a flag. That's why distros can ship thousands of
them in production kernels.

## event-dir
What's in `events/<group>/<event>/`?
---
`enable` (write 1 or 0), `filter` (an expression on the event's fields),
`format` (the fields and print format), `id` (the number perf and BPF
attach by) and `trigger`. `events/<group>/enable` and `events/enable`
switch a whole group or everything; they read `X` when mixed.

## set-event (react, medium)
You enable two events with `echo sched:sched_process_exec > set_event`,
then `echo sched:sched_process_fork > set_event`. Only fork is on. Why?
---
`set_event` is the list of enabled events, and `>` truncates it: writing
replaces the whole list. Use `>>` to add one; `echo > set_event` turns
every event off. Writing `events/<group>/<event>/enable` has the same
effect for one event.

## ring-buffer (medium)
Where do enabled events go, and what happens when nobody reads them?
---
Into a per-CPU ring buffer in kernel memory (`buffer_size_kb` per CPU).
When it's full, the oldest entries are overwritten (`options/overwrite`
is 1). So ftrace is lossy by design: fine for debugging, not a record you
can rely on.

## trace-vs-pipe (react)
You `cat trace_pipe`, then `cat trace`, and the events are gone from
`trace`. Why?
---
`trace_pipe` is a consuming read: what it shows is removed from the
buffer, and it blocks waiting for more. `trace` is a snapshot that leaves
the buffer as it is; `echo > trace` clears it.

## tracing-on (react)
An event's `enable` is 1, but `trace` stays empty. What else switches
recording?
---
`tracing_on`, the master switch for the buffer: at 0, enabled events
record nothing. `echo 1 > tracing_on` turns recording back on (it's 1 at
boot).

## system-wide (medium)
Does an enabled event trace one process? How do you narrow it?
---
No, events are system-wide: every process that hits it. Narrow with the
event's `filter` (e.g. `filename ~ "*echo*"`, fields from `format`) or
with `set_event_pid`. `set_event_pid` doesn't follow children unless
`options/event-fork` is 1, so a shell's PID alone catches nothing it
starts.

## sudo-redirect (react)
As a normal user, `sudo echo 1 > /sys/kernel/tracing/tracing_on` says
"Permission denied". Why?
---
The `>` is done by your own shell, as you, before `sudo` runs; only `echo`
gets root. Use `echo 1 | sudo tee FILE` or `sudo sh -c 'echo 1 > FILE'`.
Userspace (shell) rule, not a tracefs one.

## users (medium)
How do trace-cmd, perf and bpftrace relate to tracefs?
---
All use the same kernel tracepoints (userspace front ends, kernel hooks).
`trace-cmd` drives the tracefs files and buffer. `perf` and `bpftrace`
attach to a tracepoint by its `id` through `perf_event_open` or BPF and
collect into their own buffers. tracefs is the bare interface underneath,
needing only `echo` and `cat`.

## vs-audit (medium)
ftrace events vs the Linux audit system: when do you want which?
---
ftrace: debugging and performance, lossy overwriting buffer, nothing kept
across reboots. Audit: security records. The kernel audit subsystem
emits events for rules set with `auditctl` (syscalls, file watches), and
the userspace `auditd` writes them to `/var/log/audit/audit.log`. It is
built not to lose records silently: a full backlog is counted, and with
`auditctl -f 2` the kernel panics instead.

## function-tracer (medium)
Trace events vs the function tracer?
---
Events are fixed tracepoints with fields. A tracer, chosen in
`current_tracer` (`available_tracers` lists them), instruments code
instead: `function` records every kernel function entry (patched in at
run time), `function_graph` entries and exits with durations. Narrow it
with `set_ftrace_filter`; `nop` turns it off.

## trace-line (medium)
Read this `trace_pipe` line:
`cat-543 [000] .l... 169.689843: sched_process_exec: filename=/run/current-system/sw/bin/cat pid=543 old_pid=543`
---
`cat-543`: the task's name (`comm`) and PID when the event fired. `[000]`:
the CPU. `.l...`: five flag columns (next card). `169.689843`: timestamp
in seconds, from `trace_clock` (default `local`, roughly time since
boot). Then the event name and its fields, printed by the event's own
format. The header of the `trace` file labels every column.

## trace-flags (hard)
What do the five flag columns (`.l...`) in a trace line mean?
---
In order, `.` meaning not set or zero:
1. irqs-off: `d` interrupts off, `b` softirqs (bottom halves) off, `D` both.
2. need-resched: a reschedule is pending. `n` normal, `l` lazy (waits for
   the next tick or return to userspace), `p` preempt flag only; `N`, `L`,
   `b`, `B` are combinations.
3. context: `h` hard IRQ, `s` softirq, `H` hard IRQ inside a softirq,
   `z` NMI, `Z` NMI inside a hard IRQ.
4. preempt-depth: how many times preemption is disabled (hex).
5. migrate-disable: how many times the task is pinned to this CPU.

`.....` is an ordinary task in process context.

## format-file (medium)
Where do you see which fields an event has, and how it prints them?
---
`events/<group>/<event>/format`: the common fields (`common_pid`...),
the event's own fields with types, and the `print fmt` that makes the text
line. Filters use these field names, and perf and bpftrace read the same
file to decode the raw records.

## exec-fields (medium)
`sched_process_exec` prints `filename`, `pid` and `old_pid`. What are they,
and when does it fire?
---
After a successful `execve` has loaded the new program (failed execs don't
fire). `filename`: the path that was exec'd, as passed to `execve`.
`pid`: the task now. `old_pid`: its PID before the exec. They differ only
when a non-main thread execs: the kernel gives it the thread group
leader's PID.

## self-exec (react)
Your first `cat trace_pipe` with `sched_process_exec` on shows a line for
`cat` itself. Why?
---
The event is system-wide and fires for every successful exec, and
starting `cat` is one. The shell forks, the child execs `cat`, the event
fires, and that `cat` then reads its own record out of the buffer. Filter
it out with the event's `filter` or `set_event_pid`.

## pipe-one-reader (react, medium)
A second `cat trace_pipe` fails with "Device or resource busy". Why?
---
`trace_pipe` takes events out of the buffer as it reads them, so the
kernel lets only one process open it at a time (`EBUSY` for the next
one). Read the non-consuming `trace` file instead, or one CPU's buffer each
from `per_cpu/cpuN/trace_pipe`. `trace_pipe` also prints no header, only
the event lines.

## irq-context (medium)
A trace line shows `h` in the context column. Whose line is it, and what
was running?
---
An interrupt handler was running: a device (or timer) raised a hardware
interrupt and the kernel ran its handler on this CPU, borrowing it from
whatever task was there. The `comm-PID` is that interrupted task, a
bystander. `s` is a softirq: deferred kernel work, run right after a hard
IRQ or by `ksoftirqd`. All of it is kernel side.

## irq-vs-signal (react, medium)
"`h` means the process was handling a signal." What's wrong?
---
An interrupt and a signal are different things. An interrupt comes from
hardware to the kernel, and its handler runs in kernel mode on a borrowed
CPU, for no particular process. A signal is sent by the kernel or another
process to one process. It is delivered when that process next returns to
userspace, and its handler runs in user mode in the process's own context,
so trace lines show `.` there. Signal events: `events/signal/` (`signal_generate`,
`signal_deliver`).

## preempt-gap (hard)
A trace line shows `n` (reschedule pending) with preempt-depth `1`. What
does that tell you?
---
The scheduler wants this CPU for another task, but the current code has
preemption disabled (a spinlock, `preempt_disable()`), so the switch must
wait until the depth drops to 0. That wait is scheduling latency.
Latency tracers (`preemptoff`, `irqsoff`, `wakeup`, when built into the
kernel) measure these gaps.

