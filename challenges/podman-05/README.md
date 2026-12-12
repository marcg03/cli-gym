# Answer: Read a container's output

```sh
podman logs chatty > out.txt
```

- A container's stdout and stderr are kept (journald or a file, by
  `log_driver`). `-f` follows, `--since 10m` and `--tail N` limit.

**Remember:** `podman logs NAME`.
