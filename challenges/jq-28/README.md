# Answer: Format dates and tab-separated output

```sh
jq -r '.[] | [.user, (.ts | todate)] | @tsv' logins.json > out.txt
```

- `todate` = `strftime("%Y-%m-%dT%H:%M:%SZ")` in UTC; `fromdate` goes back.
  `@tsv` joins an array with tabs and escapes them; `@csv` quotes strings.

**Remember:** `todate`/`fromdate`, `@tsv`.
