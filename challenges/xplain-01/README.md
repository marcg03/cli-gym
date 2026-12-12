# Answer: Get git status in a stable format for scripts

```sh
git -C repo status --porcelain > out.txt
```

- `--porcelain` (v1) looks like `--short` but is promised stable and ignores
  color and `status.*` settings; `--porcelain=v2` adds more detail, `-z` ends
  entries with NUL.
- "Porcelain" means the opposite in git's own vocabulary (user-facing
  commands), yet `--porcelain` means machine output. Other tools say it
  differently: `systemctl --plain`, `lsblk -r` (raw) / `-P` (pairs), `nmcli -t`
  (terse), `ip -br` / `-o`.

**Remember:** `git status --porcelain`: stable output for scripts.
