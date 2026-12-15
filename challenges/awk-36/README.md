# Answer: Drop the last field of each line

```sh
awk '{NF--} 1' paths.txt > out.txt
```

- Setting NF rebuilds `$0` with OFS: lower it to drop fields, raise it to add
  empty ones. Lines are rejoined with single spaces.
- A line with one field becomes empty.

**Remember:** Lowering NF cuts the trailing fields.
