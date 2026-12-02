# Answer: Ignore case only when the pattern is lowercase

```sh
rg -n -S todo > out.txt
rg -S todo
```

- `-S` (smart case) ignores case if the pattern is all lowercase, and respects it
  otherwise. `-i` always ignores case, `-s` always respects it.

**Remember:** `-S` smart case, `-i` ignore case.
