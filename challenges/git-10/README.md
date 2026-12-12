# Answer: Print commits your way

```sh
git log --format='%an: %s' > out.txt
```

- `%h` short hash, `%H` full hash, `%an` author name, `%ae` email, `%ad` date,
  `%ar` relative date, `%s` subject.

**Remember:** `git log --format='%h %an %s'`.
