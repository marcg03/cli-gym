# Answer: Replace text in every line

```sh
sed 's/colour/color/' style.txt > out.txt
```

- sed reads a file line by line, applies its commands, and prints every line.
- `s/OLD/NEW/` (substitute) replaces the first match of OLD on each line with NEW.
- OLD is a pattern, like in grep. The file itself is not changed.

**Remember:** `sed 's/old/new/' file` prints the file with old replaced.
