# Answer: Run a command only if the first worked

```sh
mkdir backup && cp notes.txt backup/
```

- Every command ends with an exit status: 0 means success, anything else failure.
- `a && b` runs b only if a succeeded. If mkdir fails, nothing is copied.
- `a; b` runs both, whatever happens.

**Remember:** `a && b` runs b after a success.
