# Answer: Use jq's answer in a shell test

```sh
if jq -e '.features.search' config.json >/dev/null; then echo yes; else echo no; fi > out.txt
if jq -e '.features.search' config.json >/dev/null; then echo yes; fi
```

- `-e` sets the exit status from the last output: 1 for `false` or `null`, 0
  otherwise. Without it jq exits 0 whenever the JSON parses.

**Remember:** `jq -e` for tests.
