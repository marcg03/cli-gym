# Answer: Change the case of part of a line

```sh
sed -E 's/^([^=]*)=/\U\1\E=/' env.txt > out.txt
```

- In GNU sed's replacement, `\U` upper-cases until `\E`, `\L` lower-cases,
  `\u` / `\l` change only the next character: `s/\w+/\u&/g` capitalises
  words.

**Remember:** `\U ... \E` in the replacement (GNU).
