# Answer: Find leaked memory

```sh
valgrind --leak-check=full ./names 2>&1 | sed -n 's/.*definitely lost: \([0-9,]*\) bytes.*/\1/p' > out.txt
```

- valgrind runs the program on a simulated CPU and tracks every allocation.
  `--leak-check=full` lists each leak with the call stack that allocated it
  (build with `-g` for line numbers).

**Remember:** `valgrind --leak-check=full ./prog`.
