# Answer: Mount a host folder read-only in a container

```sh
podman run -d --name web -v /srv/data:/data:ro gym-app:1 sleep 1000
```

- `-v SRC:DEST[:OPTIONS]` binds a host path (or a named volume); `ro` makes it
  read-only, `Z` and `z` relabel for SELinux, `U` chowns for rootless.
  `--mount type=bind,src=,dst=,ro` is the long form.

**Remember:** `-v SRC:DEST:ro`.
