# Answer: Move without overwriting

```sh
mv -n new/* docs/
```

- `-n` skips files that exist in the target; they stay where they were. `-i`
  asks. Without either, mv replaces silently.

**Remember:** `mv -n` never overwrites.
