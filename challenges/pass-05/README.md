# Answer: Use a store in another folder

```sh
PASSWORD_STORE_DIR=~/.local/share/password-store pass show email/tuta > tuta.txt
```

- `PASSWORD_STORE_DIR` moves the store; export it in your shell profile (home-
  manager's `programs.password-store.settings` does that) so every command and
  extension sees it.
- `pass` alone lists the store as a tree.

**Remember:** `PASSWORD_STORE_DIR=path pass ...`.
