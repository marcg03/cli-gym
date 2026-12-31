# Answer: Find out why a script misses text that is there

```sh
if grep -q -e "$text" deploy.txt 2>/dev/null; then      # or: grep -q -- "$text"
```

- grep takes `--now` as one of its own options and stops with "unrecognized
  option". The quotes don't help: the shell removes them before grep starts.
- `2>/dev/null` hides that message, and `if` treats every status except 0 as
  false. So an error (status 2) looks the same as no match (status 1).
- To find such a bug, remove `2>/dev/null` and run the script again.

**Remember:** a pattern from a variable can start with `-`: `grep -e "$text"`.
