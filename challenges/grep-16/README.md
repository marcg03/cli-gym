# Answer: Hide the file names

```sh
grep -h TODO *.md > out.txt
```

- `-h` leaves out the file names when searching several files.
- `-H` does the opposite: it adds the file name even for a single file.

**Remember:** `grep -h` hides file names.
