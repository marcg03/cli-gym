# Answer: Stop on the first failing line

```sh
sed -i '1i strict_env' proj/.envrc
direnv allow proj
```

- `.envrc` runs without `set -e`. `strict_env` turns on
  `set -euo pipefail` for the rest of the file; `strict_env = true` under
  `[global]` in `direnv.toml` does it for every `.envrc`. `unstrict_env
  CMD` runs one command without it.

**Remember:** `strict_env`.
