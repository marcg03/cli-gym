# Answer: Count lines

```sh
wc -l poem.txt > out.txt
```

- `wc` (word count) counts lines, words and bytes. `-l` asks for lines only.
- It counts newline characters, so an empty line counts too.

**Remember:** `wc -l file` counts lines.
