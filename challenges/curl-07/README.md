# Answer: Send a query with special characters

```sh
curl -s -G --data-urlencode 'q=rock & roll' http://127.0.0.1:8080/search > out.txt
```

- `&`, spaces, `#`, `+` and `%` break a hand-written URL: `?q=rock & roll`
  ends the query at the space, and `&` starts a new parameter.
- `--data-urlencode` encodes the part after `=`; without `-G` it goes in a
  POST body. `-G` (`--get`) moves all `-d` data into the URL.
- curl's URL globbing treats `[]{}` specially: `-g` turns it off.

**Remember:** `-G --data-urlencode 'q=...'` URL-encodes the value and puts it in the query string.
