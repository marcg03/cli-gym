# Answer: Give a bare uid a name

```sh
useradd -u 1234 -M -s /run/current-system/sw/bin/nologin runner
getent passwd 1234
```

- Kernel: a process with uid 1234 is fine; the kernel never needs a name, so
  files, permissions and signals all work.
- Userspace: bash's `\u` in the prompt asks NSS for the name of uid 1234
  (`getpwuid`), finds no `/etc/passwd` line, and prints `I have no name!`.
  `whoami` fails the same way; `id` prints bare numbers.
- A passwd line with that number is all it needs.

**Remember:** `I have no name!` = uid without a passwd line: add one with
that uid.
