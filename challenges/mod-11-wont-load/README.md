# Answer: Find why a module won't load

```sh
modprobe -c | grep dummy          # the config that applies, from every file
grep -r dummy /etc/modprobe.d/    # which file it is in
rm /etc/modprobe.d/site.conf      # or delete the two lines
modprobe dummy
```

- `blacklist dummy` stops the kernel from loading it by alias, which is what `ip
  link add ... type dummy` relies on.
- `install dummy .../true` replaces loading with a command, so `modprobe dummy`
  "succeeds" and nothing is loaded. `modprobe -v` shows the command it runs.
- When a module won't load and the error is odd or missing, look at the merged
  config first.

**Remember:** `modprobe -c | grep name` shows every rule about a module.
