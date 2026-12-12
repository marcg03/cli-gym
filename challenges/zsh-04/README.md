# Answer: Match only folders

```sh
print -l project/**/*(/) > out.txt
```

- A glob qualifier in brackets at the end filters matches: `(/)` folders, `(.)`
  plain files, `(@)` links, `(x)` executables.

**Remember:** `*(/)` folders, `*(.)` files.
