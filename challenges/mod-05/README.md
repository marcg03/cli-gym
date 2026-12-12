# Answer: Find who uses a module

```sh
lsmod | awk '$1 == "cfg80211" { print $4 }' | tr ',' '\n' > out.txt
lsmod | grep cfg80211
```

```
cfg80211   1335296  2 mac80211_hwsim,mac80211
```

- The columns of `lsmod`: name, size, how many users, and which modules use it.
- The same list is in `/sys/module/cfg80211/holders/`.
- These users are why `modprobe -r cfg80211` fails while they are loaded.

**Remember:** the last column of `lsmod` is "used by".
