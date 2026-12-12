# Answer: Unpack only some files

```sh
cpio -id '*.conf' < etc.cpio
```

- With `-i` and `-t`, arguments are shell-style patterns matched against the
  whole path, and `*` also matches `/`. Quote them so the shell leaves them.
- `-f` inverts: everything except the matches.

**Remember:** `cpio -id 'pattern' < a.cpio`: arguments are patterns.
