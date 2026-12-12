# Answer: Run a container with a read-only root

```sh
podman run -d --name web --read-only gym-app:1 sleep 1000
```

- `--read-only` drops the writable layer: the image can't be changed at run
  time. podman still mounts tmpfs on `/tmp`, `/run` and `/var/tmp` unless
  `--read-only-tmpfs=false`.

**Remember:** `--read-only`.
