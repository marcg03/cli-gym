# Answer: Run a command in firejail

```sh
firejail --quiet --noprofile "$@"
```

- firejail is a setuid-root sandbox: namespaces, seccomp and capabilities
  driven by per-program profiles in `/etc/firejail` (`firefox.profile`...).
  `--noprofile` starts from its bare default, `--profile=FILE` picks one.
- Inside, `$container` is `firejail`.

**Remember:** `firejail --noprofile cmd`.
