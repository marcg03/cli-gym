# Answer: Turn on firejail's syscall filter

```sh
firejail --quiet --noprofile --seccomp "$@"
```

- The default filter blocks calls like `mount`, `kexec_load`, `ptrace`,
  `reboot`. `--seccomp=call,...` adds to it, `--seccomp.drop=` and
  `--seccomp.keep=` build lists. `firejail --debug-syscalls` lists names.

**Remember:** `--seccomp`.
