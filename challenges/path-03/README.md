# Answer: Get a clean absolute path

```sh
realpath docs/../docs/./a.txt > out.txt
```

- `realpath` makes a path absolute, removes `.` and `..`, and follows links.

**Remember:** `realpath path`.
