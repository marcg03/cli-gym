# Answer: Run the same OCI bundle with runc

```sh
cd /root/bundle
runc run -d demo
runc list
```

- runc (Go, Docker's default) and crun (C, podman's default on most distros)
  implement the same OCI runtime spec and take the same commands: `spec`,
  `run`, `create`/`start`, `exec`, `state`, `kill`, `delete`. Their state is
  separate (`/run/runc` and `/run/crun`).

**Remember:** OCI runtimes share the bundle format and commands.
