# Answer: Force line endings for some files

```
*.sh text eol=lf
```

- `.gitattributes` sets per-path behavior: `text eol=lf` or `eol=crlf` fixes line
  endings whatever each person's `core.autocrlf` says. A CRLF shell script fails
  with `bad interpreter: /bin/sh^M`.

**Remember:** `.gitattributes`: `*.sh text eol=lf`.
