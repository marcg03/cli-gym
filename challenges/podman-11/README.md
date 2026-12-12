# Answer: Build an image from a Containerfile

```sh
podman build -t gym-app:2 -f /root/Containerfile /root
podman run --rm gym-app:2 cat /built
```

- `podman build` (buildah inside) runs each `RUN` in a container on top of the
  `FROM` image and commits a layer. With a local base image it needs no
  network. `-f` names the file, the last argument is the build context.

**Remember:** `podman build -t NAME:TAG -f FILE CONTEXT`.
