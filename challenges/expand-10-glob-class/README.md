# Answer: Match a set of characters

```sh
cat q[12].csv > out.txt
```

- `[12]` matches one character from the set. Ranges work too: `[1-2]`, `[a-z]`.
- `[!12]` matches any one character that is not in the set.

**Remember:** `[abc]` matches one of those characters.
