# Answer: Mark where a variable name ends

```sh
fruit=apple
echo "${fruit}s" > out.txt
```

- `$fruits` would look for a variable named `fruits`, which is empty.
- `${fruit}` marks exactly where the name ends.

**Remember:** `${var}text` when letters follow.
