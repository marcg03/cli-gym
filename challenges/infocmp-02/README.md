# Answer: List capabilities one per line

```sh
infocmp -1 foot > out.txt
grep setaf out.txt     # then, for example
```

- `-1` prints one capability per line instead of packing them into wide lines.

**Remember:** `infocmp -1` for grepping.
