# Answer: Search only some paths

```sh
rg -n -g 'src/**/*.py' timeout > out.txt
rg -g 'src/**/*.py' timeout
```

- `-g GLOB` includes matching paths, `-g '!GLOB'` excludes them. Quote globs so
  the shell doesn't expand them first.

**Remember:** `-g 'glob'`, `-g '!glob'`.
