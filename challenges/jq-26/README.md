# Answer: Read an environment variable in jq

```sh
REGION=eu-west jq -r '.[] | select(.region == env.REGION) | .name' servers.json > out.txt
```

- `env.NAME` (or `$ENV.NAME`) reads the environment, so no quoting tricks with
  `--arg` are needed. Values are strings.

**Remember:** `env.VAR` / `$ENV.VAR`.
