# Answer: See the assembly

```sh
gcc -S add.c
```

- `-S` stops after compiling to assembly: `add.s`. Add `-O2` to see what the
  optimizer does, `-masm=intel` for Intel syntax.

**Remember:** `gcc -S` for assembly.
