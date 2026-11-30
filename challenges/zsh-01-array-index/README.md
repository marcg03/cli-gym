# Answer: Count array elements from 1

```sh
fruits=(apple banana cherry)
print $fruits[1] > out.txt
```

- zsh counts array elements from 1, bash from 0. `$fruits[0]` is empty in zsh.
- zsh doesn't need braces: `$fruits[1]` works.
- `print` is zsh's own echo. `print -l` prints one argument per line.

**Remember:** zsh arrays start at 1.
