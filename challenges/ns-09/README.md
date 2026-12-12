# Answer: Read a file inside a service's mount namespace

```sh
nsenter -t "$(systemctl show -p MainPID --value vault)" -m cat /tmp/key > out.txt
```

- `nsenter -t PID` joins the namespaces of PID you name: `-m` mount, `-n`
  network, `-p` PID, `-u` UTS, `-U` user, `-a` all. It runs your command
  there, with your binaries if the mount namespace still shows them.

**Remember:** `nsenter -t PID -m cmd`.
