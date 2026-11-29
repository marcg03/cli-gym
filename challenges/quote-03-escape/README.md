# Answer: Escape one character

```sh
echo "say \"hi\" for \$5" > out.txt
```

- A backslash makes the next character plain. In double quotes it works on
  `"`, `$`, `` ` `` and `\`.
- Outside quotes, it works on anything, even a space: `cat my\ notes.txt`.

**Remember:** `\` escapes one character.
