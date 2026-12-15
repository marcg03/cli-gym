# Answer: Skip lines without the delimiter

```sh
cut -s -d: -f2 hosts.txt > out.txt
```

- By default a line without the delimiter is printed whole, whatever field
  you asked for. `-s` (`--only-delimited`) drops such lines.

**Remember:** `cut -s`: only lines that contain the delimiter.
