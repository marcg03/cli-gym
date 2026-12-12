# Answer: Match whole paths with a regex

```sh
find reports -regextype posix-extended -regex '.*/report-[0-9]{4}-[0-9]{2}\.csv' > out.txt
```

- `-regex` matches the *whole path*, so start with `.*/`. The default regex
  flavor is emacs-like; `-regextype posix-extended` gives `{4}` and `|`.

**Remember:** `-regex` matches the whole path; `-regextype posix-extended`.
