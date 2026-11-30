# Answer: Run a program that is not found

```sh
file report          # interpreter /lib64/ld-linux-x86-64.so.2
ls /lib64/ld-linux-x86-64.so.2      # No such file or directory
patchelf --set-interpreter "$(patchelf --print-interpreter "$(command -v ls)")" report
```

- "No such file or directory" for a file that exists means its interpreter is
  missing: a binary for another distro, a 32-bit binary without 32-bit libraries,
  or a script whose `#!` line points nowhere.
- Fix it by pointing it at a loader that exists (`patchelf`), or by running the
  loader by hand: `/path/to/ld-linux-x86-64.so.2 ./report`.

**Remember:** "not found" on an existing program: check its interpreter with `file`.
