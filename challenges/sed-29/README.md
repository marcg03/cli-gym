# Answer: Join continued lines

```sh
sed -e ':a' -e '/\\$/N' -e 's/\\\n//' -e 'ta' build.sh > out.txt
```

- `N` appends a newline and the next line to the pattern space. `:a` sets a
  label, `ta` jumps back to it if the last `s` replaced something, so a
  line continued twice gets joined twice.
- `b label` jumps always, `T label` if no substitution happened.

**Remember:** `:a`, `N`, `s/\\\n//`, `ta`: loop while there's something to join.
