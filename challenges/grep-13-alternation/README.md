# Answer: Match one pattern or another

```sh
grep -E 'lion|tiger' zoo.txt > out.txt
```

- With `-E`, `|` means "or": the line matches if either side matches.
- Without `-E`, write it as `'lion\|tiger'`, or use `-e lion -e tiger`.

**Remember:** `grep -E 'a|b'` matches a or b.
