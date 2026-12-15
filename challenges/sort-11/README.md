# Answer: Sort by score, then by name

```sh
sort -t, -k2,2nr -k1,1 scores.csv > out.txt
```

- Letters after a key (`n`, `r`, `h`, `V`, `f`, `b`...) apply to that key
  only. A global `-r` would also reverse the names.

**Remember:** Options per key: `-k2,2nr`.
