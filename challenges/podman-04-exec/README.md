# Answer: Run a command in a running container

```sh
podman exec web hostname > out.txt
```

- `exec` runs another process in a running container (`-it` for an
  interactive shell: `podman exec -it web sh`).

**Remember:** `podman exec NAME cmd`.
