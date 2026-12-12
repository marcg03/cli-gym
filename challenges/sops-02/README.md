# Answer: Point sops at a key file

```sh
SOPS_AGE_KEY_FILE=keys/thinkpad-x230.txt sops -d secrets/restic.yaml > restic.yaml
```

- `SOPS_AGE_KEY_FILE` names a key file, `SOPS_AGE_KEY` holds the key itself,
  and `SOPS_AGE_KEY_CMD` runs a command that prints it (for example from `pass`).
- The error without it, "Failed to get the data key", lists every place sops looked.

**Remember:** `SOPS_AGE_KEY_FILE=path sops -d file`.
