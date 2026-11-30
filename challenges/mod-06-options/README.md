# Answer: Set a module parameter for good

```sh
echo 'options mac80211_hwsim radios=3' > /etc/modprobe.d/hwsim.conf
modprobe -r mac80211_hwsim && modprobe mac80211_hwsim
iw phy | grep -c Wiphy
```

- `modprobe` reads every `/etc/modprobe.d/*.conf` when it loads a module, and
  applies the `options name key=value` lines for it.
- It only takes effect at the next load. `modprobe -c` prints the merged config.

**Remember:** `options name key=value` in `/etc/modprobe.d/*.conf`.
