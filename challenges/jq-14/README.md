# Answer: Combine many JSON documents

```sh
jq -s 'map(.bytes) | add' events.jsonl > out.txt
```

- jq runs the filter once per input document. `-s` (slurp) reads them all into
  one array first. `add` sums numbers, joins strings or merges arrays.

**Remember:** `-s` slurp into one array; `add`.
