Using ftrace through tracefs (the kernel's built-in tracer, no extra tools),
enable the `sched:sched_process_exec` tracepoint, which fires each time a
process successfully starts a new program.
