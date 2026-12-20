# Answer: Find passwords without a symbol

```sh
grep -v '[[:punct:]]' passwords.txt > out.txt
```

- `[[:punct:]]` is every visible character that is not a letter or a digit:
  ``!"#$%&'()*+,-./:;<=>?@[\]^_`{|}~``. Space is not in it.
- Listing the symbols by hand is how `]`, `\`, `^` and `-` get lost: inside
  brackets they need special places.
- `-v` keeps the lines where no symbol matched.

**Remember:** `[[:punct:]]` is every ASCII symbol, `]` `\` `^` `-` included; space is not one.
