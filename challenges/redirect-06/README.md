# Answer: Save both with the short form

```sh
cat a.txt missing.txt b.txt &> out.txt
```

- In bash, `&> file` is short for `> file 2>&1`. `&>> file` appends both.
- It's not in plain POSIX sh, so scripts meant for any shell use the long form.

**Remember:** `&> file` catches everything, in bash.
