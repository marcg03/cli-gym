# Answer: Split a stream of files

```sh
while read -r id type size; do   # the header line, and not a byte more
  head -c "$size" > "out/$id"    # exactly size bytes
  read -r newline                # the newline after the content
done
```

- `read` and `head` take turns on one standard input. It works because each takes
  exactly its share: the shell's `read` goes byte by byte on a pipe, and `head -c N`
  never asks for more than N bytes.
- `head -n 1` can't stand in for `read` here: on a pipe it reads a big block and the
  bytes after the line are lost.
- Looking for the next header with `sed` or `awk` breaks as soon as a file holds a
  line that looks like one. The size is the only safe guide.
- HTTP bodies (`Content-Length`) and tar entries work the same way: a header with a
  size, then that many bytes.

**Remember:** header, then N bytes: `read -r ... n; head -c "$n"`.
