# Answer: Run a setuid script

```sh
ls -l /opt/bin/report                    # -rwsr-xr-x root: setuid looks set
su alice -c /opt/bin/report              # real 1000, effective 1000
printf '%s\n' 1000 1000 > out.txt
```

- Kernel: it ignores setuid and setgid on `#!` scripts. It would exec the
  interpreter by path, and someone could swap the script in between, so the
  interpreter runs with alice's uids and the script reads as alice.
- The same bit on a compiled program (`id`, `passwd`) does set the effective
  uid to root. For a script, use sudo, a compiled wrapper, or a service.

**Remember:** setuid does nothing on scripts.
