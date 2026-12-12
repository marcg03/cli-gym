# Answer: Find commits whose changes match a pattern

```sh
git log -G 'timeout=[0-9]+' --format=%s > out.txt
```

- `-G REGEX` lists commits with a changed line matching. `-S TEXT` only counts
  occurrences, so it misses a change from `timeout=30` to `timeout=60`: the
  count stays the same.

**Remember:** `-G` = changed lines match, `-S` = count changed.
