# Answer: Count the processes of a pipeline

```sh
strace -f -o trace.txt bash -c 'echo hi | tr a-z A-Z | wc -c'
grep -E 'clone|execve' trace.txt
```

- bash forks one child per command of the pipeline (3), and each child execs
  its program. `echo` is a builtin: its child is a copy of bash that runs it
  without an exec, so only `tr` and `wc` are executed (2).
- `-f` follows children. On Linux `fork()` is the `clone` system call.
- POSIX: fork, exec, pipelines. Linux only: clone, clone3.

**Remember:** a pipeline is one fork per command; builtins fork but don't exec.
