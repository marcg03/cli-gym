# Answer: Sort a NUL-separated list

```sh
find in -type f -print0 | sort -z > list
```

- `sort -z` (and `uniq -z`, `head -z`, `tail -z`, `cut -z`, `grep -z`, `sed -z`)
  treat NUL as the line end, so a list from `find -print0` stays one record per
  name.
- To read it on screen: `tr '\0' '\n' < list`. To loop: `while IFS= read -r -d ''
  f; do ...; done < list`.

**Remember:** `sort -z` sorts NUL-separated records (also uniq, head, tail, sed, grep).
