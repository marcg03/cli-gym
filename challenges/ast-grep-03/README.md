# Answer: Match repeated code

```sh
ast-grep run -p '$A === $A' -l js checks.js > out.txt
```

- A metavariable used twice must match the same code both times: here a
  comparison of something with itself, a classic bug.

**Remember:** a repeated `$A` must match the same code.
