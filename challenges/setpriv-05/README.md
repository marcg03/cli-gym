# Answer: Make root an ordinary user

```sh
setpriv --securebits=+noroot,+noroot_locked "$@"
```

- With `SECBIT_NOROOT`, uid 0 gets no capabilities at exec: root becomes a
  plain user that only owns root's files. `_locked` makes the bit permanent.
- Other bits: `no_setuid_fixup`, `keep_caps`, `no_cap_ambient_raise`.

**Remember:** `--securebits=+noroot,+noroot_locked`.
