# Answer: Replace from the nth match on

```sh
sed 's/,/;/3g' rows.csv > out.txt
```

- A number flag picks the Nth match (`s/,/;/3`), `g` all of them; together
  (`3g`) the Nth and all later ones.

**Remember:** `s/x/y/Ng`: the Nth match and every one after (GNU).
