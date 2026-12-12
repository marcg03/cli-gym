# Answer: Run a command in a folder's environment

```sh
direnv exec proj sh -c 'echo "$API_URL"' > out.txt
```

- `direnv exec DIR CMD...` loads the `.envrc` found from DIR upwards, then
  runs CMD in that environment. Handy in scripts, cron jobs and editors that
  don't run the shell hook.
- The `$` must be expanded inside, hence `sh -c '...'`.

**Remember:** `direnv exec DIR cmd`.
