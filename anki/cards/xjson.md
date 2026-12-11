# JSON output across tools

## flags
JSON output in each tool?
---
| Tool | Flag |
|---|---|
| `ip` | `-j` (`-p` pretty) |
| `lsblk`, `findmnt` | `-J` |
| `journalctl` | `-o json` (one object per line), `-o json-pretty` |
| `systemctl list-units` | `-o json` (also `json-pretty`) |
| `lvs`, `vgs`, `pvs` | `--reportformat json` |
| `sqlite3` | `-json` |
| `rg` | `--json` (one message per line) |
| `nix` | `--json` on most subcommands |
| `yq` | `-o json` |
| `coredumpctl`, `busctl` | `--json=short`/`pretty` |

git, ps, df, find and fd have none: use their format options instead.

## lines-vs-doc (medium)
JSON Lines vs one document: which tools print which?
---
One object per line: `journalctl -o json`, `rg --json`, `jq -c`. One
document: `ip -j`, `lsblk -J`, `sqlite3 -json`, `nix ... --json`. jq reads
both; `jq -s` slurps lines into one array.

## nix-json (medium)
`nix eval --json` vs `nix-instantiate --eval --json`, and `nix path-info --json`?
---
`nix eval --json` and `nix-instantiate --eval --json` convert a Nix value
(strict). Many nix commands take `--json` for their own report: `nix
path-info --json`, `nix flake metadata --json`, `nix derivation show` (always
JSON), `nix profile list --json`.

## jq-escape (hard, react)
`journalctl -o json | jq .MESSAGE` prints an array of numbers. Why?
---
journald stores fields with control or non-UTF-8 bytes as an array of byte
values. Decode with `jq -r '.MESSAGE | if type == "array" then implode else
. end'`, or use `-o cat` for plain messages.
