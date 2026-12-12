# Answer: Count the fields on each line

```sh
awk '{print NF}' sentences.txt > out.txt
```

- `NF` on its own is a number: how many fields the line has. An empty line has 0.

**Remember:** `awk '{print NF}'` counts the words on each line.
