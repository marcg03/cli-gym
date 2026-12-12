# Answer: Read the kernel command line

```sh
cat /proc/cmdline > out.txt
```

- The bootloader passes these parameters: the root filesystem, `quiet`, `console=`,
  and options for built-in drivers (`module.param=value`).
- The first thing to check when a boot option "doesn't work": did it arrive?

**Remember:** `/proc/cmdline` is what the kernel was booted with.
