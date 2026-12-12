# Answer: Rebuild when a header changes

```make
CFLAGS = -g -MMD -MP
...
-include $(wildcard *.d)
```

- `-MMD` makes gcc write `main.d` listing the headers `main.o` used; including
  those files teaches make the dependencies. `-MP` avoids errors when a header
  is deleted, `-include` ignores missing `.d` files on the first build.

**Remember:** `-MMD -MP` + `-include *.d`.
