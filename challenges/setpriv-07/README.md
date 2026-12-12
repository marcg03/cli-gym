# Answer: Allow writes to one folder with Landlock

```sh
setpriv --landlock-access fs \
  --landlock-rule path-beneath:execute,read-file,read-dir:/ \
  --landlock-rule path-beneath::/root/work "$@"
```

- Rules add up: each allows its accesses under its path. An empty access list
  (`path-beneath::/root/work`) allows everything there.

**Remember:** One `--landlock-rule` per path; rules add up.
