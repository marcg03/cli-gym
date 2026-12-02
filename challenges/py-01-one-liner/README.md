# Answer: Run Python from the command line

```sh
python3 -c 'import sys; print(sum(int(l) for l in open("nums.txt")))' > out.txt
python3 -c 'print(sum(int(l) for l in open("nums.txt")))'
```

- `-c CODE` runs code from the command line; `;` separates statements.
  `sys.stdin` reads a pipe: `... | python3 -c 'import sys; ...'`.

**Remember:** `python3 -c 'code'`.
