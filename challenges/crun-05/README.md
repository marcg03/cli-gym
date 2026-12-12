# Answer: Run a command in a running OCI container

```sh
crun list
crun exec demo hostname > out.txt
```

- `exec` starts another process in the container's namespaces and cgroup, like
  `nsenter` for OCI containers (`-t` for a terminal).

**Remember:** `crun exec ID cmd`.
