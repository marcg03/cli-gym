# Answer: Load an image from a file

```sh
podman load -i /srv/images/gym-app.tar
podman images              # localhost/gym-app  1  ...
```

- `podman load` reads a docker archive (or OCI archive) made by `podman save`,
  `docker save` or Nix's `dockerTools`: images move between machines with no
  registry. Without a registry name, the image lives under `localhost/`.

**Remember:** `podman load -i FILE`.
