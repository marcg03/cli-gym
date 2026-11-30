# Answer: Create a GPG key

```sh
gpg --quick-gen-key 'Marc Gym <marc@gym.local>' default default never
gpg --full-gen-key           # asks everything
```

- `--batch --passphrase ''` skips prompts (scripts only; protect real keys).
  `gpg -k` lists public keys, `-K` secret keys.

**Remember:** `gpg --quick-gen-key 'Name <mail>'`, `gpg -k`/`-K`.
