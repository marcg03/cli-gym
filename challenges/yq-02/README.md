# Answer: Convert YAML to JSON

```sh
yq -o json config.yaml        # -p sets the input format: yq -p json -o yaml
```

- `-o` picks the output format: `yaml`, `json`, `props`, `xml`, `csv`.

**Remember:** `yq -o json`, `-p` for input.
