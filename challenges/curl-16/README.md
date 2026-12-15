# Answer: Fetch a page compressed

```sh
curl --compressed -o news.txt http://127.0.0.1:8080/news.txt
```

- It sends `Accept-Encoding` with the methods curl supports, and unpacks
  the body by its `Content-Encoding`.
- `-H 'Accept-Encoding: gzip'` alone gets you the compressed bytes, saved
  as they came.
- Browsers always ask for compression; curl only with this option.

**Remember:** `curl --compressed` asks for gzip/brotli/zstd and decompresses the reply.
