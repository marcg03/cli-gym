# Answer: Find which container ran out of memory

```sh
podman inspect -f '{{.Name}} {{.State.ExitCode}} {{.State.OOMKilled}}' api importer mailer
echo importer > out.txt
```

- 137 is 128 + 9: the process ended by signal 9, `SIGKILL`. It doesn't say who sent it.
- Kernel: at the memory limit it sends `SIGKILL`, and logs it (`journalctl -k -g oom`, with
  the container's ID in the path).
- podman: `podman kill` sends it too, and so does `podman stop` when the program ignores
  `SIGTERM` for 10 seconds. A program that is PID 1 in its container ignores `SIGTERM`
  unless it handles it, so `sleep` always ends this way.

**Remember:** 137 is `SIGKILL`; check `.State.OOMKilled`.
