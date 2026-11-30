# Answer: Take part of a value

```sh
day=2026-11-30
echo "${day:5:2}" > out.txt
```

- `${var:offset:length}` takes length characters from offset, counting from 0.
- `${var: -2}` takes the last 2 (note the space before the minus).

**Remember:** `${var:start:length}`.
