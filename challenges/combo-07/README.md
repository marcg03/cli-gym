# Answer: Sort a table but keep its header on top

```sh
{ head -n 1; sort -t, -k3,3 -nr; } < sales.csv > sorted.csv
```

- The braces give both commands one stdin. On a regular file, GNU head reads a block but seeks back to just after the line it printed, so sort starts at line 2. From a pipe it can't seek back: there, use `(read -r h; echo "$h"; sort ...)` or `awk 'NR==1; NR>1 | "sort ..."'`.
- `head -n 1 sales.csv; tail -n +2 sales.csv | sort -t, -k3,3 -nr` (in braces, redirected once) is the plain form.
- Sorting the whole file puts the header wherever `sales` sorts: with `-n` it counts as 0, so last with `-r`.
- `-t,` splits on commas and `-k3,3` sorts on the third field only.

**Remember:** `{ head -n 1; sort ...; } < file`: both commands read the same open file, head takes the first line and sort gets the rest.
