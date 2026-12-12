# Answer: Give a firejail sandbox a minimal /dev

```sh
firejail --quiet --noprofile --private-dev "$@"
```

- Keeps `null`, `zero`, `random`, ttys and sound and video devices;
  `--nosound` and `--novideo` drop those.

**Remember:** `--private-dev`.
