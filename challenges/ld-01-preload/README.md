# Answer: Override a library function

```sh
gcc -shared -fPIC -o fixed.so fixed.c
LD_PRELOAD=./fixed.so ./dice > out.txt
```

- Libraries in `LD_PRELOAD` load first, so their symbols win. Used for
  mocking, tracing (`libfaketime`) and hacks; ignored for setuid programs.

**Remember:** `LD_PRELOAD=./lib.so prog`.
