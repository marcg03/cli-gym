# Answer: Run a throwaway container

```sh
podman run --rm gym-app:1 cat /msg > out.txt
```

- `podman run IMAGE CMD` creates and starts a container; `--rm` deletes it
  when it exits (otherwise `podman ps -a` keeps it, stopped).

**Remember:** `podman run --rm IMAGE cmd`.
