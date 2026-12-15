# Answer: Combine two lsof filters

```sh
lsof -t -a -c agent -i | sort -n > out.txt
```

- `lsof -c agent -i` lists every `agent` process plus every process with a
  socket: OR is the default. `-a` makes all selections apply at once.
- Gotcha: `-c agent` matches names that start with `agent` (prefix); use
  `-c /^agent$/` for an exact match.

**Remember:** lsof ORs its selection options; `-a` ANDs them.
