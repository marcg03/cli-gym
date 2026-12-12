# Answer: There is no assurance this key belongs to the named user

```sh
gpg --quick-lsign-key 03A00A327289CC4400F00B6019D4635ADC810F0F
gpg -e -r alin@example.org -o calendar.txt.gpg calendar.txt
```

- "unusable public key" in batch mode, or "There is no assurance this key belongs
  to the named user" interactively: the key is imported but not valid, because
  nobody you trust has signed it.
- A local signature (`lsign`) with your own key makes it valid for you only and
  is never exported. `--trust-model always` skips the check entirely; avoid it.

**Remember:** verified fingerprint = `gpg --quick-lsign-key <fpr>`.
