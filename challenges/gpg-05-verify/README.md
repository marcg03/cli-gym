# Answer: Find the file with a good signature

```sh
gpg --verify report-2.txt.sig report-2.txt     # Good signature / BAD signature
```

- With a detached signature, name the signature first, then the data. The exit
  status is 0 only for a good signature.

**Remember:** `gpg --verify file.sig file`.
