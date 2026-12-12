# Answer: Match files at any depth

```sh
print -l project/**/*.log > out.txt
```

- `**/` matches any number of folders, including none. The results are sorted.
- bash has it too, after `shopt -s globstar`.

**Remember:** `**/*.log` searches all subfolders.
