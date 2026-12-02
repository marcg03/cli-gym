# Answer: Copy without overwriting

```sh
cp -n new/* docs/
```

- `-n` (no-clobber) skips files that exist. Newer versions prefer the spelling
  `--update=none`. `-i` asks for each one instead.
- Without it, cp overwrites silently.

**Remember:** `cp -n` never overwrites.
