# Answer: Download only the start of a file

```sh
curl -s -r 0-511 -o head.bin http://127.0.0.1:8080/files/app.iso
```

- `-r 0-511` is the first 512 bytes, `-r -500` the last 500, `-r 1000-`
  from byte 1000 on. The server answers `206 Partial Content`.
- A server without range support sends the whole file with 200; check
  `Accept-Ranges: bytes` in the headers first.

**Remember:** `curl -r START-END` asks for a byte range (inclusive).
