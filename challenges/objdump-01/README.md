# Answer: Disassemble a function

```sh
objdump -d --disassemble=twice add.o > out.txt
```

- `-d` disassembles the code sections; `--disassemble=NAME` only that symbol.
  `-S` mixes in source lines when built with `-g`.

**Remember:** `objdump -d`.
