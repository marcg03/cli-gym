# Answer: Replace regardless of case

```sh
sed 's/linux/GNU\/Linux/gI' report.txt > out.txt
```

- The `I` flag makes the pattern ignore case, like `grep -i`. It's a GNU sed flag.
- Flags combine: `gI` is every match, any case.
- The `/` inside the replacement must be escaped here, or use another delimiter.

**Remember:** `s/old/new/I` ignores case.
