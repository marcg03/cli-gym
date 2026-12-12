# Answer: Find the repeated lines

```sh
sort ips.txt | uniq -d > out.txt
```

- `uniq -d` prints repeated lines once; `-D` prints every copy; `-c` counts.
- `-d` elsewhere: `cut -d` delimiter, `date -d` a date, `ls -d` the folder
  itself, `du -d` depth, `diff -d` smaller diff, `git branch -d` delete.

**Remember:** `uniq -d` = the repeated lines (after `sort`).
