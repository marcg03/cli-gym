# Answer: Drop a header line with tail

```sh
tail -n +2 data.csv > out.txt
```

- `tail -n 2` is the last 2 lines; `tail -n +2` starts *at* line 2 and keeps
  the rest. `head -n -1` is the mirror: all but the last line.
- The same job elsewhere: `sed 1d`, `awk 'NR > 1'`, `sed -n '2,$p'`.

**Remember:** `tail -n +N` starts at line N; `head -n -N` drops the last N.
