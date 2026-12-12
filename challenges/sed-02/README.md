# Answer: Replace every match, not just the first

```sh
sed 's/teh/the/g' notes.txt > out.txt
```

- Without a flag, `s` only replaces the first match on each line.
- The `g` (global) flag after the last `/` replaces all of them.

**Remember:** `s/old/new/g` replaces every match.
