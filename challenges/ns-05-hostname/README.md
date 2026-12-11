# Answer: Rename the host inside a namespace

```sh
unshare -u sh -c 'hostname box; exec sleep 1000' &
nsenter -t "$(pgrep -fx 'sleep 1000')" -u hostname     # box
```

- A UTS namespace holds the hostname and domain name. `unshare -u` runs a
  program in a new one, starting with a copy of the current name.

**Remember:** `unshare -u` then `hostname` inside.
