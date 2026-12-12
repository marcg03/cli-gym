# Answer: Look up a value by name

```sh
declare -A port=([web]=80 [db]=5432 [cache]=6379)
echo "${port[db]}" > out.txt
```

- `declare -A` makes an associative array: keys are strings.
- Without it, bash reads `db` as a number (0), so every key lands on index 0.

**Remember:** `declare -A map`, then `${map[key]}`.
