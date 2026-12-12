# Answer: Print a string without quotes in jq, yq and nix

```sh
jq -r .name app.json > jq.txt
yq -r .name app.yaml > yq.txt
nix eval --raw -f app.nix name > nix.txt
```

- Quotes come from printing the value as JSON (or Nix). jq and yq say `-r`
  (`--raw-output`), nix says `--raw`; `nix eval --json` prints JSON.
- yq (mikefarah's, `yq-go`) prints YAML strings bare already, so `-r` changes
  nothing there; with `-o json` it quotes them again. sqlite3 `-json`, `rg
  --json` and `ip -j` have no raw mode: pipe through `jq -r`.

**Remember:** Unquoted strings: `jq -r`, `yq -r`, `nix eval --raw`.
