# Answer: Read a core against the build that made it

```sh
eu-unstrip -n --core core                  # build ID of the crashed binary
readelf -n releases/*/app | grep -e File -e 'Build ID'
gdb releases/1.4/app core                  # then: bt
```

- Line numbers live in the binary's DWARF, not in the core. A rebuild that
  only adds a comment moves every line after it, while the code (and so every
  address) stays the same: gdb then shows confident but wrong lines.
- gdb warns about a mismatch only sometimes (`warning: core file may not
  match specified executable file` when the build IDs differ); don't count
  on it.
- Keep each shipped binary or its debug info, keyed by build ID: that's what
  `.build-id` trees, debuginfod and `coredumpctl` rely on.

**Remember:** Match the core's build ID to a release, then debug with that exact binary.
