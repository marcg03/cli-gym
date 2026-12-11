# Answer: Fail when a unit is too exposed

```sh
echo 'systemd-analyze security --offline=yes --threshold=5 "$1"' > gate.sh
```

- `--threshold=N` makes the command fail when the score is above N: a CI gate
  for unit files. `--no-pager` and `--json=short` help in scripts.

**Remember:** `--threshold=N`: exit non-zero above N.
