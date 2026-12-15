# Answer: Compare a field as a number

```sh
awk '$3 > 100' sizes.txt > out.txt
```

- Fields that look like numbers compare numerically with numbers, but a
  string constant (`"100"`) makes awk compare as text: `"99" > "100"` because
  `9` sorts after `1`.
- To force a number, add 0 (`$3 + 0`); to force a string, concatenate `""`.

**Remember:** A quoted constant forces a string comparison.
