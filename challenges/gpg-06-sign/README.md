# Answer: Sign a file

```sh
gpg --armor --detach-sign release.tar     # -a -b; writes release.tar.asc
gpg --clearsign msg.txt                   # signature around readable text
```

- Detached keeps the file untouched, which is what release downloads ship.
  `-u KEY` picks which of your keys signs.

**Remember:** `gpg -a -b file`, `--clearsign`.
