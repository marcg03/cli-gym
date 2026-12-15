# Answer: Read records separated by blank lines

```sh
awk -v RS= -F '\n' '{print $1, $2}' contacts.txt > out.txt
```

- An empty RS makes each block of non-blank lines one record; several blank
  lines in a row count as one separator. Newline always separates fields
  then; `-F '\n'` makes each line exactly one field.

**Remember:** `RS=` (empty): paragraph mode.
