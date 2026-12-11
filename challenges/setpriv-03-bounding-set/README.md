# Answer: Empty root's bounding set

```sh
setpriv --bounding-set=-all "$@"
```

- The bounding set caps the capabilities a process can gain at exec, even as
  root. `-all` empties it, `+all,-sys_admin` keeps all but one.

**Remember:** `setpriv --bounding-set=-all`.
