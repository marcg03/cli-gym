# Answer: Read an image's default command

```sh
podman image inspect --format '{{json .Config.Cmd}}' gym-app:1 > out.txt
```

- `inspect` prints an image's or container's JSON; `--format` picks fields with
  Go templates (`{{.Config.Env}}`, `{{json .}}`).

**Remember:** `podman image inspect --format '{{...}}'`.
