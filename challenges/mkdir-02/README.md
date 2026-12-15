# Answer: Create a private folder in one step

```sh
mkdir -m 700 vault
```

- `-m` sets the mode at creation, ignoring the umask. With `-p`, it applies
  only to the last folder; parents get the default mode.

**Remember:** `mkdir -m MODE`.
