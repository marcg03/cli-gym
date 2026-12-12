# Answer: Make a numbered sequence

```sh
echo day{1..7} > out.txt
```

- `{1..7}` counts from 1 to 7, `{a..e}` goes through letters, `{01..10}` pads
  with zeros, and `{0..20..5}` steps by 5.
- Ranges can't use variables: `{1..$n}` stays as it is. Use `seq 1 "$n"` then.

**Remember:** `{1..7}` makes a range.
