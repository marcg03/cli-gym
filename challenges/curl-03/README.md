# Answer: Get only the status code

```sh
curl -s -o /dev/null -w '%{http_code}\n' http://127.0.0.1:8080/health > out.txt
```

- `-w` (`--write-out`) prints variables after the transfer: `%{http_code}`,
  `%{content_type}`, `%{size_download}`, `%{time_total}`, `%{url_effective}`,
  `%{redirect_url}`, `%{json}` (all of them). Add `\n` yourself.
- `-s` hides the progress meter. curl itself exits 0 on a 503: HTTP errors
  aren't failures without `-f`.

**Remember:** `-w '%{http_code}'` prints the status code; `-o /dev/null` drops the body.
