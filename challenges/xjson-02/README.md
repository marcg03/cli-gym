# Answer: Convert YAML to JSON

```sh
yq -o json config.yaml > config.json
```

- `-o` (`--output-format`) picks the output: `json`, `yaml`, `toml`, `xml`,
  `props`, `csv`; `-p` picks the input format. `-I 0` with `-o json` prints
  compact JSON.
- Same idea elsewhere: `journalctl -o json`, `systemctl -o json`; `nix eval
  --json` converts a Nix value.

**Remember:** `yq -o json` converts YAML to JSON.
