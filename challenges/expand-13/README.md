# Answer: Replace text in a value

```sh
title="my holiday photos"
echo "${title// /_}" > out.txt
```

- `${var/old/new}` replaces the first match, `${var//old/new}` every match.
- Like sed's s command, but inside the shell, on one value.

**Remember:** `${var//old/new}` replaces all.
