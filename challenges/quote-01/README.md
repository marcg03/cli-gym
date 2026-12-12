# Answer: Keep text exactly as typed

```sh
echo 'price: $5, path: $HOME' > out.txt
```

- Inside single quotes nothing is special: no `$`, no `*`, no backslash.
- With double quotes, `$5` and `$HOME` would be expanded.
- A single quote can't go inside single quotes. Write `'it'\''s'`, or use double
  quotes.

**Remember:** `'...'` is literal.
