# Answer: Keep output in input order

```sh
parallel -k ./ping.sh :::: hosts.txt > out.txt
```

- Output comes in finishing order by default; `-k` keeps input order. `::::`
  reads arguments from a file. Each job's output stays whole (no interleaving).

**Remember:** `-k` keeps order; `:::: file`.
