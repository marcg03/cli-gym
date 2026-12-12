# Answer: Split on more than one character

```sh
awk -F'[,;]' '{print $2}' mixed.txt > out.txt
```

- The separator can be a pattern. `[,;]` means a comma or a semicolon.
- `-F', *'` would split on a comma followed by any number of spaces.

**Remember:** `awk -F'[,;]'` splits on either character.
