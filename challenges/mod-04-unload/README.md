# Answer: Unload a module

```sh
modprobe -r mac80211_hwsim
lsmod | grep 80211     # nothing left
```

- `modprobe -r` unloads a module, then the modules it depended on that nothing
  else uses anymore.
- `rmmod name` unloads only that one module.
- A module in use (Used by in `lsmod` is not 0) can't be unloaded.

**Remember:** `modprobe -r name` unloads it and its unused dependencies.
