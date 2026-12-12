# Answer: Show extended capabilities

```sh
infocmp -x foot-direct > out.txt
```

- `-x` includes the user-defined capabilities that newer terminals rely on:
  `RGB` (24-bit color), `Smulx` (curly underlines), `Ms` (OSC 52 clipboard),
  `Ss` (cursor shape). Without it they are left out.
- Always use `-x` when copying an entry to another machine.

**Remember:** `infocmp -x` for the extended capabilities.
