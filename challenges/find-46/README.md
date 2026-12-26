# Answer: List files with their permissions

```sh
find site -type f -printf '%m %p\n' > out.txt
```

- `%m` is the mode in octal, `%M` the `ls -l` way (`-rw-r--r--`).
- `%u` and `%g` add the owner and group names (`%U`, `%G` the numbers): a quick
  audit is `-printf '%m %u:%g %p\n'`.

**Remember:** `%m` octal mode, `%M` symbolic, `%u:%g` owner and group.
