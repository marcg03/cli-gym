# Answer: Use a file name with spaces

```sh
cat "my notes.txt" > out.txt
```

- Without quotes, cat gets two names, `my` and `notes.txt`, and finds neither.
- Tab completion adds the backslashes for you: `my\ notes.txt`.

**Remember:** quote names that have spaces.
