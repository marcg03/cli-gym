# Answer: Fix an image name podman can't find

```sh
podman images                       # localhost/gym-app  1
podman tag gym-app:1 gym-app:latest
podman run --rm gym-app echo hi
```

- A name without a tag means `:latest`. Only `gym-app:1` exists, so podman
  looks for `gym-app:latest` in the registries of
  `/etc/containers/registries.conf`.

**Remember:** No tag means `:latest`.
