# Answer: Split a value into an array

```sh
csv=red,green,blue
print -l ${(s:,:)csv} > out.txt
```

- Flags in brackets right after `${` change an expansion: `(s:,:)` splits at
  commas, `(j:,:)` joins with commas, `(U)` uppercases, `(o)` sorts.

**Remember:** `${(s:,:)var}` splits, `${(j:,:)arr}` joins.
