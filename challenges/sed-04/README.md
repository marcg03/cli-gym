# Answer: Reuse the match in the replacement

```sh
sed 's/TODO/[&]/g' todo.txt > out.txt
```

- In the replacement, `&` stands for the text that matched.
- It shines with patterns: `s/[0-9][0-9]*/(&)/g` puts every number in brackets.
- For a literal `&`, write `\&`.

**Remember:** `&` in the replacement is the whole match.
