# Answer: Search code by structure

```sh
ast-grep run -p 'console.log($$$ARGS)' -l js src > out.txt
```

- The pattern is code, matched on the syntax tree, so spacing and line breaks
  don't matter. `$X` matches one node, `$$$X` any number. `-l` sets the
  language.

**Remember:** `ast-grep run -p 'code($A)' -l lang`.
