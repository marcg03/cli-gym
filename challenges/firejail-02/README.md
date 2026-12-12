# Answer: Give a firejail sandbox an empty home

```sh
firejail --quiet --noprofile --private "$@"
```

- A tmpfs over the home folder (and `/root`), with only a few skeleton files.
  `--private=DIR` uses DIR as the home instead, kept between runs.

**Remember:** `--private`.
