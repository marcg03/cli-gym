# Answer: Read a build recipe

```sh
nix derivation show .#default > out.txt
```

- It prints the `.drv` as JSON: builder, args, environment, inputs and outputs.
  The way to see exactly what a build will run.

**Remember:** `nix derivation show`.
