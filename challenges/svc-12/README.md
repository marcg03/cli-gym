# Answer: Forbid a service from starting

```sh
systemctl mask printer
```

- `mask` links the unit to `/dev/null`: no start, no dependency can pull it in.
  `unmask` undoes it.
- `disable` only removes it from boot; it can still be started.

**Remember:** `mask` is a stronger disable.
