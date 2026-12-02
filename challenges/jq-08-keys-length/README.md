# Answer: Count and list keys

```sh
jq -c 'length, (.[0] | keys)' users.json > out.txt
```

- `length` of an array, object or string. `keys` gives sorted keys,
  `keys_unsorted` the original order. `,` outputs both results.

**Remember:** `length`, `keys`, `,` for several outputs.
