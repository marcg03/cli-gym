# Answer: Find the kernel version

```sh
uname -r       # release: picks the folder in /lib/modules
uname -a       # everything, with the architecture (uname -m)
cat /proc/version
```

- The modules on disk must match `uname -r`. After a kernel update and before a
  reboot, `modprobe` can fail because the running kernel's folder is gone.

**Remember:** `uname -r` is the running kernel.
