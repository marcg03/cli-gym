# Answer: Match any one of several characters

```sh
grep '[0-9]' inventory.txt > out.txt
```

- `[...]` matches any one character from the set inside it.
- `[0-9]` is a range: any digit. `[a-z]` is any lowercase letter, `[aeiou]` any vowel.
- `[^0-9]` (with `^` first inside) is any character that is not a digit.

**Remember:** `[0-9]` matches one digit.
