# Answer: Rerun a build when files change

```sh
ls *.c | entr make
```

- entr reads the files to watch from stdin and runs the command once, then on
  every change. `-c` clears the screen first, `-s 'cmd'` runs a shell command.

**Remember:** `ls files | entr cmd`.
