# Answer: Copy an image into podman's store

```sh
skopeo copy docker-archive:/srv/images/gym-app.tar containers-storage:localhost/gym-app:copied
podman images
```

- `containers-storage:` is the store podman, buildah and CRI-O share
  (`/var/lib/containers/storage`, or `~/.local/share/containers` rootless).

**Remember:** `containers-storage:` is podman's store.
