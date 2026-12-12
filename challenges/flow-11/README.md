# Answer: Read fields into variables

```sh
while IFS=, read -r name age; do echo "$name is $age"; done < people.csv > out.txt
```

- read splits the line at the characters in `IFS` (spaces and tabs by default)
  and gives one field per variable. The last variable gets the rest of the line.
- `IFS=,` before read sets it for that read only.

**Remember:** `while IFS=, read -r a b; do`.
