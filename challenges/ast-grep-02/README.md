# Answer: Rewrite code by structure

```sh
ast-grep run -p 'console.log($$$A)' -r 'logger.info($$$A)' -l js -U src
```

- `-r` gives the replacement, using the pattern's variables. Without `-U`
  (`--update-all`) it only shows the diff; `-i` asks for each one.

**Remember:** `-r 'new($A)' -U` to apply.
