# Answer: Loop over an array

```sh
source servers.sh
for s in "${servers[@]}"; do echo "$s"; done > out.txt
```

- `"${servers[@]}"` gives every element as its own word, spaces kept.
- Without the quotes, `web 1` splits into two.

**Remember:** `"${arr[@]}"`, always quoted.
