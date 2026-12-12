# Answer: Find why a file is ignored

```sh
git check-ignore -v debug.log > out.txt
```

- `-v` prints the file, line number and pattern that matched.

**Remember:** `git check-ignore -v file`.
