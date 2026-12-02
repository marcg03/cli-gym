# Answer: Check which download was tampered with

```sh
for m in mirror*; do gpg --verify $m/deploy.sh.asc $m/deploy.sh; done
```

`mirror2` says "BAD signature from Alin": its file was changed after signing.

- `gpg --verify sig file` checks a detached signature; the exit code is 0 only
  for a good one. "Good signature" with "This key is not certified" means
  the file is intact but you haven't verified the key itself.
- Reading the files side by side would not tell you which one Alin signed.

**Remember:** `gpg --verify file.asc file`, trust the exit code.
