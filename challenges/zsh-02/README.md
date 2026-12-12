# Answer: Use a variable without quotes

```sh
f='team plan.txt'
cat $f > out.txt
```

- zsh doesn't split unquoted variables at spaces, so `$f` stays one word. bash
  would pass `team` and `plan.txt`.
- Globs inside variables aren't expanded either.

**Remember:** in zsh, `$var` is one word.
