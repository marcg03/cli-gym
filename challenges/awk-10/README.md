# Answer: Act only on matching lines

```sh
awk '/ERROR/ {print $1}' app.log > out.txt
```

- With both a pattern and an action, the action only runs on matching lines.
- This replaces a `grep ERROR | awk '{print $1}'` pipe with one command.

**Remember:** `awk '/re/ {print $1}'` filters and picks a column at once.
