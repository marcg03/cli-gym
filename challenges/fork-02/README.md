# Answer: Run a script in your own shell

```sh
./setenv.sh          # a child bash runs it: its cd and export die with it
. ./setenv.sh        # your shell reads it: same as source ./setenv.sh
```

- Running a script forks a child and execs bash in it. A process can only
  change its own working folder and environment, never its parent's.
- That's why `cd`, `export`, `exit`, `source` and `exec` must be shell builtins.
- POSIX: `.` (bash also has `source`).

**Remember:** `. script` to change your own shell.
