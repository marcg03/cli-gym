# Answer: Receive mounts without sending any

```sh
unshare -m --propagation slave sleep 1000 &
```

- `slave`: the namespace's mounts follow their master on the machine (new
  mounts, unmounts), but its own mounts stay inside. Handy for a sandbox that
  should see a USB stick plugged in later.

**Remember:** `unshare -m --propagation slave`.
