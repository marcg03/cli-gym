# Answer: Count array elements from 1

```sh
source fruits.zsh
print -l $fruits[2,4] > out.txt
```

- zsh counts array elements from 1, bash from 0. `$fruits[0]` is empty in zsh.
- `$arr[2,4]` is a slice: elements 2 to 4. zsh doesn't need braces.
- `print` is zsh's own echo. `print -l` prints one argument per line.

**Remember:** zsh arrays start at 1; `$arr[i,j]` slices.
