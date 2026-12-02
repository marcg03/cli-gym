# Answer: Import someone's public key

```sh
gpg --import alin.asc
```

- `--import` takes public or secret keys, armored or binary, from files or stdin.
  `gpg -k` lists public keys; `gpg --show-keys alin.asc` looks without importing.
- Importing doesn't make a key trusted; check its fingerprint with its owner.

**Remember:** `gpg --import file.asc`.
