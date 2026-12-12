# Answer: List names in reverse order with ls

```sh
ls -r dir > out.txt
```

- Lowercase `-r` reverses ls's sort; `-R` recurses. grep and cp read `-r` and
  `-R` as recursive (with a difference for symlinks); sort reads `-r` as
  reverse; `rm -r` and `rm -R` both recurse; `chmod -R` recurses and `chmod -r`
  removes read permission!

**Remember:** `ls -r` reverses, `ls -R` recurses; `chmod -R` recurses.
