# Answer: Change a variable's case

```sh
n=$(cat name.txt); echo "${n^^}" > out.txt
```

- `${v^^}` upper case, `${v,,}` lower case, `${v^}` first letter only. `declare
  -u v` makes a variable always upper case. Bash 4+, not POSIX sh.

**Remember:** `${v^^}` `${v,,}` `${v^}`.
