# Answer: See what the preprocessor makes

```sh
gcc -E -P macros.c > out.txt
```

- `-E` stops after the preprocessor: includes pasted in, macros expanded. `-P`
  drops the `# 1 "file"` markers.

**Remember:** `gcc -E` shows expanded macros.
