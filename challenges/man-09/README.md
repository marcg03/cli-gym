# Answer: Format a page to a width

```sh
MANWIDTH=60 man ls > out.txt
```

- man formats to the terminal's width, or 80 columns when the output is not a
  terminal. `MANWIDTH` sets it; useful for wide terminals too.
- Sent to a file or a pipe, man writes plain text with no pager.

**Remember:** `MANWIDTH=N man PAGE`.
