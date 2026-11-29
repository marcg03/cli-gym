# Answer: Select lines with a pattern

```sh
awk '/ERROR/' app.log > out.txt
```

- An awk program is `pattern {action}`. A pattern alone prints the matching lines,
  like grep.
- An action alone runs on every line, which is what the drills so far did.

**Remember:** `awk '/re/'` prints the lines that match.
