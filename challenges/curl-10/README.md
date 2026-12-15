# Answer: Stay logged in across requests

```sh
curl -s -c cookies.txt -d 'user=ana&pass=s3cret' http://127.0.0.1:8080/login
curl -s -b cookies.txt http://127.0.0.1:8080/account > out.txt
```

- `-c` (cookie jar) writes cookies in Netscape format when curl exits. `-b
  FILE` reads them; `-b 'name=value'` sends one literally.
- Use both, `-b f -c f`, to keep a session going over many calls.
- `-d 'a=1&b=2'` sends a form POST (urlencoded); encode special characters
  yourself or use `--data-urlencode` per field.

**Remember:** `-c FILE` saves cookies the server sets; `-b FILE` sends them back.
