# Answer: Split a value into an array

```sh
print -l ${(s.:.)PATH} > out.txt
```

- Flags in brackets right after `${` change an expansion: `(s.:.)` splits at
  `:`, `(j.,.)` joins with commas, `(U)` uppercases, `(o)` sorts. Any character
  can delimit the flag's argument.
- zsh also keeps `$path`, an array that mirrors `$PATH`.

**Remember:** `${(s.:.)var}` splits, `${(j.,.)arr}` joins.
