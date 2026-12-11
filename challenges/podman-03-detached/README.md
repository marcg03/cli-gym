# Answer: Start a named container in the background

```sh
podman run -d --name web gym-app:1 sleep 1000
podman ps
```

- `-d` detaches and prints the container ID; `--name` gives a name to use
  with `exec`, `logs`, `stop`, `rm`.

**Remember:** `podman run -d --name NAME IMAGE cmd`.
