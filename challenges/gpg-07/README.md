# Answer: Sign a file

```sh
gpg --detach-sign -a SHA256SUMS
```

- `--detach-sign` (`-b`) writes only the signature; `-a` makes it text and names
  it `.asc` instead of `.sig`. `--clearsign` wraps the text and the signature in
  one file; `-s` makes a binary file holding both.
- Others check it with `gpg --verify SHA256SUMS.asc SHA256SUMS`.

**Remember:** `gpg -b -a file` = `file.asc`.
