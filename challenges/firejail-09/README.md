# Answer: Drop every capability in firejail

```sh
firejail --quiet --noprofile --caps.drop=all "$@"
```

- `--caps.drop=all` empties the bounding set; `--caps.keep=chown,net_raw`
  keeps a few; `--caps` alone drops the dangerous ones.

**Remember:** `--caps.drop=all`.
