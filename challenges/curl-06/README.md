# Answer: Post JSON to an API

```sh
curl -s --json '{"name":"ana","role":"admin"}' http://127.0.0.1:8080/api/users > out.txt
```

- `-d` alone sends `Content-Type: application/x-www-form-urlencoded`, and
  JSON APIs refuse it (here 415). `--json` (curl 7.82+) is short for
  `-d DATA -H 'Content-Type: application/json' -H 'Accept: application/json'`.
- `--json @file.json` reads the body from a file (`@-` from stdin).
- `-d` implies POST; `-X` is only needed for other methods.

**Remember:** `curl --json DATA` POSTs DATA with JSON content type and accept headers.
