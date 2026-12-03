# Answer: Diff two outputs without temp files

```sh
diff <(sort a.txt) <(sort b.txt)
echo <(true)          # /dev/fd/63: what diff gets as a file name
```

- `<(cmd)` runs cmd with its output on a pipe, and puts `/dev/fd/N`, the
  pipe's read end, in the command line. Any program that takes a file name can
  read it. `>(cmd)` is the writing side.
- bash, zsh and ksh, not POSIX sh. `/dev/fd` is a Linux (and BSD) feature.

**Remember:** `<(cmd)` is a file name for cmd's output.
