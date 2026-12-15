# Answer: Sort by month name

```sh
sort -k1,1M events.txt > out.txt
```

- `-M` knows `Jan` .. `Dec` (case doesn't matter, the locale's names);
  anything else sorts before January.

**Remember:** `sort -M`: month order.
