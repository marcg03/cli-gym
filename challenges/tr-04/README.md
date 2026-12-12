# Answer: Put each word on its own line

```sh
tr ' ' '\n' < sentence.txt > out.txt
```

- `\n` stands for the newline character, so every space becomes a line break.
- `tr '\n' ' '` does the reverse: it joins all lines into one.

**Remember:** `tr ' ' '\n'` splits words onto lines.
