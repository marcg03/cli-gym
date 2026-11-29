# Answer: Count words

```sh
wc -w poem.txt > out.txt
```

- `-w` counts words: runs of characters separated by spaces, tabs or newlines.
- `-c` counts bytes and `-m` characters. With no option, wc prints lines, words
  and bytes.

**Remember:** `wc -w` counts words.
