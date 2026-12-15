# Answer: Download a file under its own name

```sh
curl -O http://127.0.0.1:8080/reports/q3.csv
```

- Without `-O` or `-o`, curl writes the body to stdout.
- `-o FILE` picks the name; `-O` takes it from the URL (`q3.csv`), in the
  current folder (`--output-dir DIR` for another). `-J` with `-O` uses the
  name from the server's Content-Disposition header instead.
- `--remote-name-all` makes every URL on the line behave as if it had `-O`.

**Remember:** `curl -O` saves to a file named like the last part of the URL.
