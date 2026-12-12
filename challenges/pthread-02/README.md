# Answer: Find a data race with ThreadSanitizer

```sh
gcc -fsanitize=thread -g -o counter counter.c
./counter
# WARNING: ThreadSanitizer: data race
#   Write of size 8 at 0x... by thread T2:
#     #0 work counter.c:9
```

- A data race: two threads touch the same memory, at least one writes, with no
  lock between them. `counter++` is a load, an add and a store; threads
  overwrite each other's results.
- `-fsanitize=thread` (gcc and clang) instruments every access; the program
  runs slower. Add `-g` for line numbers.

**Remember:** `gcc -fsanitize=thread -g`.
