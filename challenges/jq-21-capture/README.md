# Answer: Extract named parts of strings

```sh
jq -c '.[] | capture("(?<user>\\w+) logged in from (?<ip>[0-9.]+)")' events.json > out.txt
```

- `capture` turns named groups into an object and outputs nothing when the line
  doesn't match. `-c` prints each result on one line.

**Remember:** `capture("(?<name>re)")`, `-c`.
