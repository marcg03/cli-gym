# Answer: List hidden files too

```sh
ls -A box > out.txt
```

- Names starting with `.` are hidden. `-a` shows them with `.` and `..`, `-A`
  without those two.
- Written to a file or a pipe, ls puts one name per line.

**Remember:** `ls -a` all, `ls -A` all but `.` and `..`.
