# Answer: Loop over NUL-separated names in bash

```sh
find in -type f -print0 | while IFS= read -r -d '' f; do
  wc -c < "$f"
done > out.txt
```

- `read -d ''` reads up to a NUL byte (an empty delimiter is NUL), `IFS=`
  keeps leading spaces, `-r` keeps backslashes.
- `mapfile -d '' -t files < <(find ... -print0)` loads them into an array.

**Remember:** `while IFS= read -r -d '' f` reads NUL-separated names.
