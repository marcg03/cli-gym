# Answer: List numbered files in number order

```sh
ls -v frames > out.txt
```

- `-v` sorts digit runs by value, like `sort -V`. Plain ls sorts by the
  locale's collation, so `frame10` comes before `frame2`.

**Remember:** `ls -v`: natural (version) order.
