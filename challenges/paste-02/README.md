# Answer: Join files with a comma

```sh
paste -d, names.txt ages.txt > out.txt
```

- `-d` sets the separator: a quick way to build a CSV.

**Remember:** `paste -d,`.
