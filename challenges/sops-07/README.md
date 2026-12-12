# Answer: Change one value without an editor

```sh
sops set secrets/restic.yaml '["restic"]["password"]' '"quiet-lynx-42"'
```

- The value is JSON, so a string needs its own quotes inside the shell quotes.
  `sops unset file '["key"]'` removes one.
- Good for scripts; by hand, `sops file` opens the decrypted file in `$EDITOR`.

**Remember:** `sops set file '["a"]["b"]' '"value"'`.
