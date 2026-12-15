# Answer: Make a download script notice HTTP errors

```sh
#!/bin/sh
curl -sf -o prices.txt http://127.0.0.1:8080/prices.txt
```

- Without `-f`, curl's exit status only reports transport problems: any
  HTTP answer, even 500, is a success.
- `--fail-with-body` also exits 22 but still saves the error page.
- `-sS`: silent, but still print errors; the usual script set is `-fsSL`.

**Remember:** `curl -f` (`--fail`) exits 22 on HTTP errors (400 and up) and writes no body.
