# Answer: Make one folder read-only in firejail

```sh
firejail --quiet --noprofile --read-only=/srv "$@"
```

- `--read-only=PATH` remounts one path read-only; `--read-write=PATH` opens a
  path under it again.

**Remember:** `--read-only=PATH`.
