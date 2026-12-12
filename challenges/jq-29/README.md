# Answer: Test every element of an array

```sh
jq -r '.[] | select(all(.checks[]; .ok)) | .id' tickets.json > out.txt
```

- `all(gen; cond)` and `any(gen; cond)`. Like in logic, `all` of an empty list
  is true, so ticket 3 passes; add `(.checks | length > 0) and` to exclude it.

**Remember:** `all(.x[]; cond)`, `any`; empty = true.
