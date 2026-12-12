# Answer: Add up per value

```sh
awk '{total[$2] += $3} END {for (t in total) print t, total[t]}' staff.txt > out.txt
```

- Same idea as counting, but `+= $3` adds the value instead of 1.

**Remember:** `total[$2] += $3` sums per group.
