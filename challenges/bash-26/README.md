# Answer: Read a last line without a newline

```sh
while read -r h || [ -n "$h" ]; do
```

- `read` returns failure at end of file even when it did read a final line
  without a newline, so the loop stops before using it. The `|| [ -n "$h" ]`
  keeps that last line.

**Remember:** `while read -r l || [ -n "$l" ]`.
