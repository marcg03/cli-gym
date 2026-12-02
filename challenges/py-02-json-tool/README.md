# Answer: Pretty-print JSON with Python

```sh
python3 -m json.tool data.json > out.txt
```

- `-m MODULE` runs a module as a script. `json.tool` validates and indents JSON;
  `--sort-keys`, `--compact`. Handy where jq is missing.

**Remember:** `python3 -m json.tool`.
