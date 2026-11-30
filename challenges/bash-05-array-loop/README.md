# Answer: Loop over an array

```sh
colors=(red 'dark green' blue)
for c in "${colors[@]}"; do echo "$c"; done > out.txt
```

- `"${colors[@]}"` gives every element as its own word, spaces kept.
- Without the quotes, `dark green` splits into two.

**Remember:** `"${arr[@]}"`, always quoted.
