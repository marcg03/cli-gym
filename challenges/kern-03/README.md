# Answer: Fix file watching

```sh
tail -f app.log                   # ... reverting to polling: Too many open files
sysctl fs.inotify                 # max_user_instances = 0
sysctl -w fs.inotify.max_user_instances=128
```

- inotify is how programs watch files. The kernel limits it per user:
  `max_user_instances` (watchers) and `max_user_watches` (watched files).
- Editors, build tools and `tail -f` hit these limits. The errors vary:
  "Too many open files", "ENOSPC: System limit for number of file watchers
  reached", or a silent fall back to polling.

**Remember:** file watching fails: `sysctl fs.inotify`.
