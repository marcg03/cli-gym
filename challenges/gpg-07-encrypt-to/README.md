# Answer: Encrypt a file for someone

```sh
gpg -e -r ana@gym.local plan.txt          # add -r you@... to read it yourself
```

- `-e -r` encrypts to the recipient's public key. gpg refuses an unverified
  key unless you sign it (`gpg --lsign-key`) or pass `--trust-model always`.

**Remember:** `gpg -e -r recipient file`.
