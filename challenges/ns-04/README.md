# Answer: Look inside a namespace

```sh
nsenter -t "$(systemctl show -p MainPID --value isolated)" -n ip -o link | awk -F': ' '{ print $2 }' > out.txt
pid=$(systemctl show -p MainPID --value isolated)
nsenter -t $pid -n ip link
```

- `nsenter -t PID` runs a command in that process's namespaces: `-n` network,
  `-m` mounts, `-p` PIDs, `-a` all. It uses your own binaries, so it works on
  containers that have no shell.
- `ip netns exec name cmd` does the same for named namespaces.

**Remember:** `nsenter -t PID -n command`.
