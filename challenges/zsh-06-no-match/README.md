# Answer: Allow a glob to match nothing

```sh
files=(*.bak(N))
print $#files > out.txt
```

- In zsh, a glob that matches nothing is an error: `no matches found`. bash
  would keep the text `*.bak`.
- The `(N)` qualifier makes it expand to nothing instead.
- `$#files` is the number of elements.

**Remember:** `*(N)` may match nothing.
