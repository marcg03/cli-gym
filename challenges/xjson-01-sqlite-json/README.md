# Answer: Get JSON out of sqlite3

```sh
sqlite3 -json shop.db 'select * from users' > users.json
```

- Each tool has its own JSON switch: `sqlite3 -json`, `ip -j`, `lsblk -J`,
  `findmnt -J`, `journalctl -o json`, `systemctl -o json`, `lvs --reportformat
  json`, `rg --json`, `nix ... --json`, `yq -o json`. git, ps and df have none.
- Then `jq` filters any of them.

**Remember:** `sqlite3 -json`; JSON flags differ per tool (`-j`, `-J`, `-o json`, `--json`).
