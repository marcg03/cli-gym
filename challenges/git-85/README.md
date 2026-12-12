# Answer: Require a ticket in every message

```sh
#!/bin/sh
# .git/hooks/commit-msg
head -n 1 "$1" | grep -qE '^SHOP-[0-9]+: '
```

- `commit-msg` gets the path of the message file as `$1`; it can check or even
  edit it.

**Remember:** `commit-msg` hook reads `$1`.
