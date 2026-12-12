# Answer: Branch on any command

```sh
if grep -q ERROR app.log; then echo 'errors found'; else echo 'no errors'; fi > out.txt
```

- if runs any command, not only `[ ]`, and checks its exit status.
- `grep -q` prints nothing and just sets the exit status: made for if.

**Remember:** `if grep -q pattern file; then`.
