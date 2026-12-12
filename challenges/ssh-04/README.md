# Answer: Change a key's passphrase

```sh
ssh-keygen -p -f id_ana          # asks; or -P old -N new
```

- `-p` rewrites the passphrase in place; the key itself (and its fingerprint)
  stays the same, so nothing on servers needs updating.

**Remember:** `ssh-keygen -p -f key`.
