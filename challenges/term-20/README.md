# Answer: File names show as escapes

```sh
locale                      # LANG=C
export LANG=C.UTF-8         # or en_US.UTF-8 if installed
```

- In the C locale programs assume ASCII: ls quotes every byte above 127 as an
  octal escape, `wc -m` counts bytes, regexes don't match accented letters.
- A UTF-8 locale fixes all of them. Check `LC_ALL` first: it overrides `LANG`.

**Remember:** mangled non-ASCII text: check `locale`, use a UTF-8 one.
