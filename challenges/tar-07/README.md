# Answer: Unpack without the top folder

```sh
tar -xf release.tar -C live --strip-components=1
```

- Each member's path loses its first N parts on extraction; members with
  fewer parts are skipped. `-C DIR` changes into DIR first.

**Remember:** `--strip-components=N`: drop N leading path parts.
