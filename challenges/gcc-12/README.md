# Answer: Catch memory errors at run time

```sh
gcc -g -fsanitize=address -o fill fill.c
./fill 2>&1 | sed -n 's/.*AddressSanitizer: \([a-z-]*\).*/\1/p' | head -n 1 > out.txt
```

- AddressSanitizer stops at the first bad access and prints its kind, the line
  and where the memory came from. `-fsanitize=undefined` catches overflows and
  other undefined behavior.

**Remember:** `-fsanitize=address` while testing.
