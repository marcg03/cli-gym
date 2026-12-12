# Answer: Change a value in place

```sh
jq '.service.port += 1' config.json > out.txt
```

- `|=` updates with a filter (`.x |= . + 1`), `+=`, `-=`, `=` set values, and
  everything else stays. jq never edits the file: write to a new one and move it.

**Remember:** `|=`, `+=`, `=` update; output is a new document.
