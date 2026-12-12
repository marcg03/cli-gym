# Answer: See which namespaces a process is in

```sh
readlink /proc/1/ns/net > out.txt
ls -l /proc/1/ns/        # one link per namespace type: net, mnt, pid, uts, ipc, user...
readlink /proc/$$/ns/net
```

- A namespace gives processes their own view of one thing: network interfaces,
  mounts, PIDs, hostname. Containers are processes in their own namespaces.
- Two processes share a namespace when the numbers match.

**Remember:** `ls -l /proc/PID/ns`.
