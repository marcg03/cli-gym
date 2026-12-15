# Answer: Look at a file's headers without downloading it

```sh
curl -sI http://127.0.0.1:8080/files/app.iso > out.txt
```

- `-I` (`--head`) asks with HEAD; the server sends the headers it would send
  for GET. `-i` (`--include`) does a normal GET and prints headers before the
  body. `-D FILE` saves headers of any request to FILE.
- Header lines end in `\r\n` (HTTP's line ending).
- Some servers answer HEAD badly; then use `-s -o /dev/null -D - URL`.

**Remember:** `curl -I` sends a HEAD request: headers only, no body.
