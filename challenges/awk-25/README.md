# Answer: Replace text inside awk

```sh
awk '{gsub(/,/, "", $2); sum += $2} END {print sum}' amounts.txt > out.txt
```

- `gsub(pattern, replacement, target)` replaces every match in target, like sed's
  `s///g`. Without a target, it works on the whole line.
- `sub()` replaces only the first match.
- awk reads `1,200` as the number 1, so the comma has to go before adding.

**Remember:** `gsub(/,/, "", $2)` cleans a field before using it.
