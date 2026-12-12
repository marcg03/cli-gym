# Answer: Check a unit file for mistakes

```sh
systemd-analyze verify /etc/systemd/system/broken.service 2>&1 | sed -n "s/.*Unknown key[^']*'\([^']*\)'.*/\1/p" > out.txt
```

- `verify` loads a unit file and reports unknown settings, missing programs and
  bad dependencies, without starting anything.

**Remember:** `systemd-analyze verify file`.
