# Answer: Match across lines

```sh
rg -U -oN --no-filename 'def (\w+)\(.*\n\s*print\(' -r '$1' src/db.py > out.txt
rg -U 'def (\w+)\(.*\n\s*print\(' src/db.py
```

- `-U` lets a pattern match `\n`. Without it, each line is searched alone.
  `--multiline-dotall` also makes `.` match newlines.

**Remember:** `-U` multiline.
