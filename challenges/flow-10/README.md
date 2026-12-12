# Answer: Read a file line by line

```sh
while read -r host; do echo "checking $host"; done < hosts.txt > out.txt
```

- `while cmd; do ...; done` repeats as long as cmd succeeds.
- `read -r var` reads one line into var, and fails at the end of input, which
  stops the loop. `-r` keeps backslashes as they are.
- `< hosts.txt` after `done` feeds the whole loop.

**Remember:** `while read -r line; do ...; done < file`.
