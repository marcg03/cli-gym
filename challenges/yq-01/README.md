# Answer: Read a value from YAML

```sh
yq '.db.host' config.yaml > out.txt
```

- yq (the Go one, mikefarah/yq) uses jq-like paths on YAML, JSON, TOML and XML.
  Strings print without quotes.

**Remember:** `yq '.path' file.yaml`.
