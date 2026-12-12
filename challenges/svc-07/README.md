# Answer: Ask whether services run

```sh
systemctl is-active alpha beta gamma > out.txt
```

- `is-active` prints `active`, `inactive`, `failed`... one line per unit, and
  exits 0 only if all are active: made for scripts.
- `is-failed` asks the opposite question.

**Remember:** `systemctl is-active name`.
