# Answer: Take part of a value

```sh
while read -r d; do echo "${d:5:2}"; done < dates.txt > out.txt
```

- `${var:offset:length}` takes length characters from offset, counting from 0.
- `${var: -2}` takes the last 2 (note the space before the minus).

**Remember:** `${var:start:length}`.
