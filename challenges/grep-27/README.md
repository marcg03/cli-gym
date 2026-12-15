# Answer: Act on whether a file matches

```sh
for f in logs/*.log; do
  if grep -q FATAL "$f"; then echo "$f yes"; else echo "$f no"; fi
done > out.txt
```

- `-q` prints nothing and exits 0 at the first match, 1 if none, 2 on an
  error (missing file). That's what `if` and `&&` test.
- `-s` hides "No such file" messages but keeps the status 2.

**Remember:** `grep -q`: no output, the exit status answers.
