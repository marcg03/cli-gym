# Answer: Fix a static link that can't find a math function

```sh
# libraries after the objects that need them:
gcc -static -Lstatic-libs -o orbit orbit.o -lm
```

- ld scans the command line left to right. From an archive (`.a`) it takes
  only the members that resolve symbols still undefined at that point; when
  `-lm` comes before `orbit.o`, nothing is needed yet, so nothing is taken.
- Shared libraries hit the same order rule with `--as-needed` (default on many
  distros and in Nix's linker wrapper).
- Circular dependencies between archives: `-Wl,--start-group -la -lb
  -Wl,--end-group`, or repeat a library.

**Remember:** The linker reads archives once, in order: put `-lm` after the objects that use it.
