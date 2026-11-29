# Answer: Cut out characters

```sh
cut -c 1-3 codes.txt > out.txt
```

- `cut -c` keeps the characters at the given positions, counting from 1.
- `1-3` is a range, `5` one position, `1,4` a list, `5-` from 5 to the end.

**Remember:** `cut -c 1-3` keeps the first three characters.
