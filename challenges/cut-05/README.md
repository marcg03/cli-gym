# Answer: Drop one column

```sh
cut -d, -f2 --complement people.csv > out.txt
```

- `--complement` inverts `-f`, `-c` or `-b`. Without it: `cut -d, -f1,3-`.

**Remember:** `cut --complement`: everything but the selection.
