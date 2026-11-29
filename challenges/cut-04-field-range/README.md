# Answer: Cut from a field to the end

```sh
cut -d , -f 2- people.csv > out.txt
```

- `2-` means field 2 to the last one, `-2` fields 1 and 2, `2-3` fields 2 and 3.
- `--complement -f 1` gives the same: every field but the first.

**Remember:** `cut -f 2-` drops the first column.
