# Answer: Print a timestamp in ISO 8601

```sh
date --iso-8601=seconds
```

- `-I` alone is the date (`2026-01-31`), `-Iminutes`, `-Iseconds`, `-Ins`
  add the time. `--rfc-3339=seconds` uses a space instead of the `T`, and `-R`
  is the email format.
- ISO 8601 orders from biggest to smallest unit, so such stamps sort as text.

**Remember:** `date -Iseconds`.
