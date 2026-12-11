# Answer: Clean up before a uid is reused

```sh
find / -xdev -uid 1001 -exec chown root {} +
```

- Kernel: files store only the uid, so whoever gets 1001 next owns them, with
  no step in between.
- Userspace: `useradd` picks the next free number from `/etc/passwd`, without
  looking at any file on disk.
- `-uid 1001` and not `-nouser`: that would also take the files of uid 1002,
  another deleted account. `-xdev` stays off `/proc` and other mounts.

**Remember:** before a uid is reused: `find / -xdev -uid N`.
