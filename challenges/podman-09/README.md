# Answer: Run a container without capabilities

```sh
podman run -d --name web --cap-drop all gym-app:1 sleep 1000
```

- Containers get a reduced default set (`CHOWN`, `NET_BIND_SERVICE`,
  `SETUID`...); `--cap-drop all` then `--cap-add` builds an allow list.
  `--security-opt no-new-privileges` stops setuid gains.

**Remember:** `--cap-drop all`.
