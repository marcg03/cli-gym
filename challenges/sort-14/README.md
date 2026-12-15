# Answer: Sort a file into itself

```sh
sort -o names.txt names.txt
```

- The shell truncates `names.txt` for `>` before sort starts, so sort reads an
  empty file. `-o` writes only after all input is read.
- The same trap hits `grep x f > f`, `sed ... f > f`: use `sed -i`, `sponge`,
  or a temporary file.

**Remember:** `sort -o FILE`: safe even when FILE is an input.
