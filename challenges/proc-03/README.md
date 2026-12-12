# Answer: Find a process's working folder

```sh
readlink /proc/$(pgrep -x hog)/cwd > out.txt
```

- `/proc/PID/cwd` is a link to the process's current folder, and
  `/proc/PID/exe` to its program. readlink prints where a link points.
- `pwdx PID` prints the same.

**Remember:** `/proc/PID/cwd` and `/proc/PID/exe`.
