# Answer: Encrypt with a passphrase only

```sh
gpg --batch --pinentry-mode loopback --passphrase lunar-kettle-42 -c backup.txt
```

- `-c` (`--symmetric`) encrypts with a passphrase instead of a public key:
  anyone with the passphrase can decrypt it with `gpg -d`.
- gpg asks for passphrases through gpg-agent and pinentry. `--pinentry-mode
  loopback` lets `--passphrase` (or `--passphrase-file`, which keeps it out of
  `ps` and shell history) supply it instead; `--batch` stops all prompts.

**Remember:** `gpg -c` = passphrase; scripts add `--batch --pinentry-mode loopback --passphrase-file f`.
