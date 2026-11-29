# Answer: Save and pass on at the same time

```sh
sort -n scores.txt | tee sorted.txt | head -n 3 > out.txt
```

- `tee file` writes its input to the file and also passes it on to its standard
  output, like a T-shaped pipe fitting.
- Handy to save a middle step, or to watch output while it's saved:
  `make | tee build.log`.

**Remember:** `| tee file |` saves a copy mid-pipe.
