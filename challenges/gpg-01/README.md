# Answer: Make a GPG key in one command

```sh
gpg --batch --passphrase '' --quick-gen-key 'Marc <marc@example.org>'
```

- `--quick-gen-key uid [algo] [usage] [expire]` uses good defaults (ed25519 for
  signing, cv25519 for encryption). `--batch --passphrase ''` skips pinentry.
- `gpg --full-gen-key` is the interactive version; `gpg -K` lists secret keys.

**Remember:** `gpg --quick-gen-key 'Name <email>'`.
