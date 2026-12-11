# Answer: Make forbidden calls fail instead of killing

```sh
systemctl status app    # code=exited, status=159 (128 + 31, SIGSYS)
systemctl edit app       # in the editor, add:
#   [Service]
#   SystemCallErrorNumber=EPERM
systemctl restart app
```

- The default action of `SystemCallFilter=` is to kill the process;
  `SystemCallErrorNumber=` makes the call return that errno instead.
  `SystemCallLog=` logs calls without blocking them.

**Remember:** `SystemCallErrorNumber=EPERM`.
