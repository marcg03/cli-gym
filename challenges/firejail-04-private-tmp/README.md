# Answer: Give a firejail sandbox its own /tmp

```sh
firejail --quiet --noprofile --private-tmp "$@"
```

- A tmpfs on `/tmp`; the X11 socket folder is kept so graphical programs work.

**Remember:** `--private-tmp`.
