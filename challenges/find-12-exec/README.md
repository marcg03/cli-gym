# Answer: Run a command on each file

```sh
find project -name '*.txt' -exec wc -l {} \; > out.txt
```

- `-exec` runs a command for every match. `{}` is replaced by the path, and `\;`
  ends the command (escaped so the shell passes it to find).
- With `+` instead of `\;`, find passes many paths to one run of the command:
  faster, and here wc would add a total line.

**Remember:** `-exec cmd {} \;` runs cmd on each file.
