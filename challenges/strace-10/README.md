# Answer: Find why a service refuses to start

```sh
grep -n ENOENT trace.txt
echo /var/lib/reportd/daily.tmpl > out.txt
```

- Read what comes after each failed call. After most of them the program
  carries on: it opens a fallback (`/usr/share/reportd/reportd.conf`,
  `en.msg`) or goes to its next step.
- After `/var/lib/reportd/daily.tmpl` it cleans up, writes its error and exits
  with 1. The last `ENOENT`, on `reportd.sock`, is part of that cleanup.
- `/etc/ld.so.preload` is missing on most systems: the dynamic loader
  (userspace) looks for it at every program start.

**Remember:** start at the error message and read up; most `ENOENT` are normal.
