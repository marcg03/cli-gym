# Answer: Restart a server when code changes

```sh
echo app.py | entr -r ./serve.sh
```

- `-r` kills and restarts a long-running command on each change. `-d` also
  exits when a new file appears in a watched folder, so `while :; do ls -d src/*
  | entr -d make; done` picks up new files.

**Remember:** `entr -r` for servers, `-d` for new files.
