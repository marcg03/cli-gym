# Answer: Load .env files without an .envrc

```sh
printf '[global]\nload_dotenv = true\n' >> ~/.config/direnv/direnv.toml
direnv allow proj
```

- With `load_dotenv = true`, a folder's `.env` counts as its env file when
  it has no `.envrc` (an `.envrc` wins). It must be allowed like an `.envrc`.

**Remember:** `load_dotenv = true` under `[global]`.
