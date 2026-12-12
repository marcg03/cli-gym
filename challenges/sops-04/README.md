# Answer: Encrypt a new secret

```sh
sops -e -i secrets/nebula.yaml
```

- sops reads `.sops.yaml` (searching up from the current folder) and uses the
  first creation rule whose `path_regex` matches the file's path, so you never
  type the keys. `-i` replaces the file; without it the result goes to stdout.
- A new secret is usually made with `sops secrets/new.yaml`, which opens an
  editor and encrypts on save.

**Remember:** `sops -e -i file`; recipients come from `.sops.yaml`.
