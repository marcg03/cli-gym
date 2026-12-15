# Answer: Call an API that needs a key header

```sh
curl -s -H 'X-Api-Key: k3y' http://127.0.0.1:8080/api/items > out.txt
```

- Repeat `-H` for more headers. `-H 'Name:'` removes a header curl would
  send; `-H 'Name;'` sends it empty.
- Common ones have their own options: `-A` (User-Agent), `-e` (Referer),
  `-b` (Cookie), `-u` (Authorization: Basic), `--oauth2-bearer TOKEN`.
- `-H @file` reads headers from a file, which keeps secrets out of `ps`.

**Remember:** `curl -H 'Name: value'` adds a request header.
