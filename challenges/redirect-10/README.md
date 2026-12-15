# Answer: Find the missing errors in a log

```sh
./backup > backup.log 2>1     # wrong: stderr goes to a file named 1
./backup > backup.log 2>&1    # right: fd 2 becomes a copy of fd 1
```

- Without `&`, the word after `>` is a file name, so `2>1` creates (or
  truncates) a file called `1`. No warning: it is a valid redirection.
- `>&` is its own operator, "duplicate fd", told apart by the shell's tokenizer
  (userspace). The kernel only sees `open("1")` in one case and `dup2(1, 2)` in
  the other.
- `&> backup.log` is the bash-only short form.

**Remember:** `2>1` is a file; `2>&1` is fd 1.
