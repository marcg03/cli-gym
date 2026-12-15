# Answer: Rename ps's column headers

```sh
ps -C worker -o pid=ID -o comm=NAME > out.txt
```

- `keyword=text` sets the header; `keyword=` empties it, and with every
  header empty there's no header line.
- Use one `-o` per renamed column: what follows `=` may swallow the rest of
  the list (`pid=ID,comm=NAME` is two columns in procps 4, one elsewhere).

**Remember:** `ps -o pid=ID -o comm=NAME`.
