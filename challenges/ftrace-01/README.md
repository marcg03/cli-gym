# Answer: Turn on a kernel trace event

```sh
cd /sys/kernel/tracing
echo 1 > events/sched/sched_process_exec/enable
cat trace_pipe            # live: every program started
echo 0 > events/sched/sched_process_exec/enable
```

- `sched:sched_process_exec` fires only after a new program is loaded;
  `syscalls:sys_enter_execve` also fires for execs that fail.
- ftrace is built into the kernel and needs no tools: `available_events` lists
  events, `current_tracer` picks a tracer (`function`, `function_graph`) and
  `set_ftrace_filter` limits it to some functions.
- `trace-cmd` and `perf trace` drive the same files.

**Remember:** `/sys/kernel/tracing/events/<group>/<event>/enable`, then `trace_pipe`.
