# Answer: Treat a file type as binary

```
*.dat binary
```

- `binary` means no diff text and no line-ending changes. `-diff` only hides the
  diff. `*.py diff=python` gives better hunk headers.

**Remember:** `.gitattributes`: `binary`, `-diff`, `diff=lang`.
