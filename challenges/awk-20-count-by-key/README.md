# Answer: Count lines per value

```sh
awk '{count[$1]++} END {for (u in count) print u, count[u]}' visits.txt > out.txt
```

- `count[$1]` is an array entry keyed by field 1. Each user gets their own counter.
- `++` adds 1. A new key starts at 0.
- `for (u in count)` visits every key, in no particular order.

**Remember:** `count[$1]++` counts per value.
