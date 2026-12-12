# Answer: Sort first, with a pipe

```sh
sort visits.txt | uniq -c > out.txt
```

- `|` (a pipe) sends the output of the command on its left into the input of the
  command on its right.
- Here sort brings equal lines together, so uniq can count them.
- `uniq -c visits.txt` alone would count each run separately.

**Remember:** `sort | uniq -c` counts lines, wherever they are.
