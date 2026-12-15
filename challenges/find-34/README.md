# Answer: List files with their change date

```sh
find logs -type f -printf '%TY-%Tm-%Td %p\n' > out.txt
```

- `%Tk` prints the modification time with strftime letter k (`%TF` is the
  whole date, `%TT` the time, `%T@` epoch seconds). `%A` is access time, `%C`
  status change; `%t` is the full time in `ctime` format.
- The date is in your local time zone (`TZ`).

**Remember:** `%T` + a strftime letter: `%TY-%Tm-%Td`, or `%TF`.
