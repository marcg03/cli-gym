# Answer: Turn pairs of lines into columns

```sh
paste - - < pairs.txt > out.txt
```

- Every `-` is standard input, read in turn: `paste - - -` makes 3 columns.
  `-d,` changes the tab; `-d ',;'` cycles through the list.

**Remember:** `paste - -`: each `-` reads the next line of stdin.
