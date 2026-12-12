# Answer: Add a bind mount to an OCI container

```sh
jq '.mounts += [{"destination": "/data", "type": "bind", "source": "/srv/data",
                 "options": ["rbind", "ro"]}]' config.json > c && mv c config.json
```

- `mounts` lists everything mounted in the container besides its root (`/proc`,
  `/dev`... by default). A bind mount is `type: bind` with the `bind` or
  `rbind` option; `ro` makes it read-only.

**Remember:** `mounts += {destination, type: bind, source, options: [rbind, ro]}`.
