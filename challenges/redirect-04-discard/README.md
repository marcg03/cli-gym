# Answer: Throw the errors away

```sh
cat a.txt missing.txt b.txt > out.txt 2> /dev/null
```

- `/dev/null` is a special file that swallows whatever is written to it.
- `2> /dev/null` is the usual way to silence error messages, for example
  "Permission denied" lines when you search all of `/` with find.

**Remember:** `2> /dev/null` hides errors.
