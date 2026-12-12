# Answer: Find the glibc a program needs

```sh
objdump -T report | grep GLIBC_            # each function and the version it needs
objdump -T report | grep -o 'GLIBC_[0-9.]*' | sort -uV | tail -1 > out.txt
ldd --version                              # the glibc of this system
```

- glibc versions its functions. A program built on a newer system asks for the
  newest version of each function it uses, and an older glibc refuses to run it:
  "version `GLIBC_2.36' not found".
- The fix is never to copy in a newer libc.so.6: build on the oldest target
  system, link statically, or run it in a container of the newer distro.

**Remember:** `objdump -T prog | grep GLIBC_` shows what it needs, `ldd --version`
what you have.
