# Answer: Take quick repeated snapshots

```sh
top -b -d 0.5 -n 4 > out.txt
```

- `-d SECONDS` sets the delay between updates (default 3, fractions allowed),
  `-n N` stops after N updates. Interactive top changes the delay with `d`.
- Each snapshot starts with its own `top - HH:MM:SS` line.

**Remember:** `top -b -d 0.5 -n 4`.
