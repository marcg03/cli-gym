# Answer: Finish a broken download

```sh
curl -C - -o app.iso http://127.0.0.1:8080/files/app.iso
```

- `-C -` reads the size of the output file and sends `Range: bytes=SIZE-`;
  `-C 5000` gives the offset by hand.
- It needs `-o` (or `-O`) to know the file, and a server that honors ranges.
- For flaky links add `--retry 5` (and `--retry-all-errors`).

**Remember:** `curl -C - -o FILE` resumes: it asks only for the bytes after FILE's size.
