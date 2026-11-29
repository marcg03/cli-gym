# Answer: Repeat for each file

```sh
for f in *.csv; do echo "$f: $(wc -l < "$f")"; done > out.txt
```

- A glob gives the loop one file name per round, safely, even with spaces in
  names. Quote `"$f"` inside.
- Never loop over `$(ls)`: names get split at spaces.

**Remember:** `for f in *.csv; do ... "$f" ...; done`.
