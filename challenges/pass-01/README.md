# Answer: Start a password store

```sh
pass init marc@example.org
```

- The store is `~/.password-store` (or `$PASSWORD_STORE_DIR`): one
  `name.gpg` file per entry, encrypted to the keys in `.gpg-id`.
- Running `pass init` again with other keys re-encrypts every entry for them;
  `pass init -p sub/folder key` sets keys for one folder.

**Remember:** `pass init <gpg-id>`.
