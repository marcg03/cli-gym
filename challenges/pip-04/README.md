# Answer: Install the newest version below a limit

```sh
.venv/bin/pip install 'geo<2'
```

- Quote it: `<` and `>` are shell redirections. PEP 440 operators: `==`,
  `!=`, `<`, `<=`, `>`, `>=`, `~=1.4` (compatible: `>=1.4,<2`), `==1.*`.
  Pre-releases are skipped unless asked for (`--pre`).

**Remember:** `pip install 'PKG<2'` (quoted).
