# Answer: Lock file to requirements.txt

```sh
cd app
uv export --format requirements-txt -o requirements.txt
```

- Pins every locked package, with hashes (`--no-hashes` to drop them);
  `--no-dev` leaves out the dev group. `uv export --format pylock.toml`
  writes the standard lock format (PEP 751).

**Remember:** `uv export --format requirements-txt`.
