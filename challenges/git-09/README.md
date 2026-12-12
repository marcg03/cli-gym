# Answer: Show the last few commits

```sh
git log -3 --format=%s > out.txt
```

- `-N` limits the count. `--format=` picks the fields, `%s` is the subject.

**Remember:** `git log -N`.
