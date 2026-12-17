# Answer: Read a file from an image that always runs its own program

```sh
podman run --rm --entrypoint cat gym-tool:1 /etc/tool.conf > out.txt
```

- A container runs Entrypoint + Cmd. `gym-tool:1` has Entrypoint
  `/bin/greet` and Cmd `world`, so `podman run gym-tool:1 cat /etc/tool.conf`
  replaces only the Cmd and runs `/bin/greet cat /etc/tool.conf`
  ("hello, cat /etc/tool.conf").
- `--entrypoint PROG` replaces the Entrypoint, and the words after the image
  become its arguments. Setting it also drops the image's Cmd.
- `--entrypoint` is one program, not a command line: `--entrypoint 'cat -n'`
  looks for a program named `cat -n`. For arguments, use a JSON array,
  `--entrypoint '["cat", "-n"]'`, or put them after the image.
- `podman image inspect gym-tool:1 --format '{{.Config.Entrypoint}} {{.Config.Cmd}}'`
  shows both.
- Userspace: podman builds the argv, crun execs it in the container's namespaces.

**Remember:** `podman run --entrypoint PROG IMAGE ARGS...`.
