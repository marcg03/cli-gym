# Answer: Run a container with no network

```sh
podman run -d --name web --network none gym-app:1 sleep 1000
```

- `--network none` (`--net`) gives a namespace with only `lo`; `host` shares
  the machine's; rootful default is a bridge, rootless uses pasta.

**Remember:** `--network none`.
