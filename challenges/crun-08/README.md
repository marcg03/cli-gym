# Answer: Let an OCI container write its root

```sh
jq '.root.readonly = false' config.json > c && mv c config.json
crun run once
```

- The default config mounts `rootfs` read-only. Container engines like podman
  instead give each container a writable overlay on top of the image.

**Remember:** `root.readonly` in config.json.
