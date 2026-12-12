# Answer: Rename many files at once

```sh
autoload -U zmv
zmv '(*).jpeg' '$1.jpg'
```

- `autoload -U zmv` loads the function. The pattern's brackets capture text,
  reused as `$1` in the new name. Quote both so the shell leaves them to zmv.
- `zmv -n` shows what it would do without renaming.

**Remember:** `zmv '(*).a' '$1.b'`.
