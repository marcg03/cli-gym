# Answer: Find the docs of a zsh builtin

```sh
man zshbuiltins
```

Then `/^ *print \[` to reach print, and read on to `-N`.

- Builtins live in the shell's own docs: zsh `man zshbuiltins` (or
  `run-help print` in zsh), bash `help NAME`. `type NAME` tells a builtin from
  a program.

**Remember:** zsh builtins: `man zshbuiltins`.
