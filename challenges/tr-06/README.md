# Answer: Fix a script with Windows line endings

```sh
tr -d '\r' < deploy.sh > fixed.sh && mv fixed.sh deploy.sh && chmod +x deploy.sh
```

- The file was saved with CRLF line ends: each line ends in `\r`, which bash
  takes as part of the command. `tr -d '\r'`, `sed -i 's/\r$//'` or
  `dos2unix` fix it; `cat -A` shows `^M$` at line ends.
- tr only reads stdin, hence the temporary file and `mv` (which drops the
  execute bit, so `chmod` again).

**Remember:** `tr -d '\r'` strips carriage returns.
