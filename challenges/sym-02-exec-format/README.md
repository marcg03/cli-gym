# Answer: Recognize a binary for another CPU

```sh
file tool        # ELF 64-bit LSB executable, ARM aarch64, ...
uname -m         # x86_64: this machine
echo aarch64 > out.txt
```

- "Exec format error" means the kernel can't run this kind of file: a binary for
  another CPU (an ARM build on an x86 server, or the reverse), or a script with no
  `#!` line run by something other than a shell.
- To run it anyway: a build for your CPU, or emulation with `qemu-aarch64` and
  binfmt_misc.

**Remember:** "Exec format error": `file` it and compare with `uname -m`.
