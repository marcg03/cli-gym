# Answer: Sum over a stream of JSON lines

```sh
jq -n 'reduce inputs.bytes as $b (0; . + $b)' access.ndjson > out.txt
```

- `-n` starts with no input; `inputs` reads the remaining values one by one, so
  memory stays flat on huge logs. `-s` (slurp) loads everything into one array
  first.

**Remember:** `jq -n 'reduce inputs ...'` streams.
