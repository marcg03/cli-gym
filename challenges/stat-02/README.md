# Answer: Read a file's mode as a number

```sh
stat -c %a deploy.sh > out.txt
```

- `-c FORMAT` (`--format`) prints chosen fields; `--printf` does the same
  but understands `\n` and adds no newline.

**Remember:** `stat -c %a`: octal mode; `%A`: `-rwxr-x---`.
