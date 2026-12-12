# Answer: Count commits per author

```sh
git shortlog -sn HEAD > out.txt
```

- `-s` shows counts instead of subjects, `-n` sorts by count. In a script, name
  the commit (`HEAD`), or shortlog waits for input.

**Remember:** `git shortlog -sn`.
