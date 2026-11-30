# Answer: Set a module parameter

```sh
modinfo -p mac80211_hwsim          # its parameters: radios is one
modprobe -r mac80211_hwsim         # unload
modprobe mac80211_hwsim radios=4   # load with a parameter
iw dev
```

- A parameter is read when the module loads, so change it by unloading and loading.
- `/sys/module/<name>/parameters/` shows the values a loaded module uses.
- To keep it across reboots: `options mac80211_hwsim radios=4` in a file under
  `/etc/modprobe.d/`.

**Remember:** `modinfo -p` to find it, `modprobe name key=value` to set it.
