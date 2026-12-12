# Answer: Check a struct's real layout

```sh
gdb -q -batch -ex 'print sizeof(struct packet)' ./net 2>/dev/null | sed -n 's/^\$1 = //p' > out.txt
gdb -q -batch -ex 'ptype /o struct packet' ./net      # offsets and holes
```

- 24, not 14: each field is aligned to its size, so padding follows `kind`
  and `flag`. Ordering fields from largest to smallest shrinks it to 16.

**Remember:** `ptype /o struct x` shows padding.
