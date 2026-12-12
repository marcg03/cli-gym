# Answer: Stop a mount from leaking out of a namespace

```sh
unshare -m sh -c '...'                      # default: --propagation private
# or, inside: mount --make-rprivate /
```

- A new mount namespace starts with copies of the mounts, in the same peer
  groups: under a shared `/`, a mount made inside propagates back.
  `--propagation unchanged` kept that. `unshare -m` defaults to `private`.

**Remember:** Shared mounts leak across namespaces: make them private first.
