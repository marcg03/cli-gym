# Answer: Cut fields and change the separator

```sh
cut -d, -f1,3 --output-delimiter=$'\t' people.csv > out.txt
```

- cut joins the fields with the input delimiter unless you give
  `--output-delimiter`, which may be longer than one character. `$'\t'` is
  bash for a tab.

**Remember:** `--output-delimiter=STR`.
