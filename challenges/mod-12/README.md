# Answer: Bring back a missing WiFi interface

```sh
lsmod | grep hwsim                              # loaded, so not a missing driver
cat /sys/module/mac80211_hwsim/parameters/radios   # 0
grep -r hwsim /etc/modprobe.d/
rm /etc/modprobe.d/wifi.conf
modprobe -r mac80211_hwsim && modprobe mac80211_hwsim
iw dev
```

- The path when a device is missing: is the driver loaded (`lsmod`, `lspci -k`)?
  With which parameters (`/sys/module/<name>/parameters/`)? Where do they come
  from (`/etc/modprobe.d/`)? What did it say (`dmesg`)?
- Parameters change only on a reload.

**Remember:** a driver that is loaded but does nothing: check its parameters.
