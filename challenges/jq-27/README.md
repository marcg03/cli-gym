# Answer: Rename every key

```sh
jq -c 'with_entries(.key |= "app_" + .)' settings.json > out.txt
```

- `with_entries(f)` = `to_entries | map(f) | from_entries`: edit `.key` and
  `.value` of each pair. `|=` updates in place.

**Remember:** `with_entries(.key |= ...)`.
