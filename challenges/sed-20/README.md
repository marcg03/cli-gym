# Answer: Keep every third line

```sh
sed -n '0~3p' rows.txt > out.txt
```

- `first~step` selects line first, then every step-th line: `1~2` odd lines,
  `0~3` lines 3, 6, 9 (line 0 doesn't exist, so it starts at 3).
- awk: `awk 'NR % 3 == 0'`.

**Remember:** `first~step` address (GNU).
