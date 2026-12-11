# Answer: Search for a pattern that starts with a dash

```sh
grep -e --force cmds.txt        # or: grep -- --force cmds.txt
```

- grep reads `--force` as an option and stops with "unrecognized option".
  `-e PATTERN` says "this is the pattern"; `--` ends the options.
- sed takes `-e` the same way (`sed -e '...'`); `printf -- '-x\n'` and `echo`
  (which takes no `--` and prints it) differ.

**Remember:** A pattern starting with `-`: `grep -e -x` or `grep -- -x`.
