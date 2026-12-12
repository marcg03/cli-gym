# Answer: Allow a glob to match nothing

```sh
for d in jan feb mar; do
  files=($d/*.bak(N))
  print "$d: $#files"
done > out.txt
```

- In zsh, a glob that matches nothing is an error: `no matches found`. bash
  would keep the text `feb/*.bak`.
- The `(N)` qualifier makes it expand to nothing instead.
- `$#files` is the number of elements.

**Remember:** `*(N)` may match nothing.
