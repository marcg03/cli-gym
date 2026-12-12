# Answer: Let a new host decrypt old secrets

```sh
sops updatekeys secrets/passwords.yaml
```

- `.sops.yaml` only applies when a file is created. `updatekeys` re-encrypts
  the file's data key for the recipients the rules now list (and drops removed
  ones); it asks to confirm, `-y` doesn't. You need a key that can decrypt it.
- Do it for every file the new host needs, then commit them.

**Remember:** new host in `.sops.yaml` = `sops updatekeys` on each file.
