# Answer: Set a file's time

```sh
touch -d '2020-01-01 12:00' report.txt
```

- `touch` creates an empty file or sets its time to now. `-d` takes a date
  string, `-r other` copies the time of another file. `-c` never creates.

**Remember:** `touch -d 'date' file`.
