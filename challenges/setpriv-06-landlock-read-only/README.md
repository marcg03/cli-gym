# Answer: Forbid all writes with Landlock

```sh
setpriv --landlock-access fs \
  --landlock-rule path-beneath:execute,read-file,read-dir:/ "$@"
```

- `--landlock-access fs` handles (forbids) every file system access;
  `--landlock-rule path-beneath:ACCESSES:PATH` allows some again under a path.
- Landlock needs no privileges and can't be lifted by the sandboxed program:
  even root inside can't write.

**Remember:** `--landlock-access fs` + `--landlock-rule path-beneath:...:/`.
