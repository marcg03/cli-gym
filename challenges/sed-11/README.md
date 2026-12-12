# Answer: Print a range of lines

```sh
sed -n '3,5p' chapters.txt > out.txt
```

- `A,B` addresses every line from A to B, inclusive.
- `3,$p` prints from line 3 to the end. `5q` quits after line 5.

**Remember:** `sed -n 'A,Bp'` prints lines A to B.
