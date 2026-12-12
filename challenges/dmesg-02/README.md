# Answer: Spot a killed process in the kernel log

```sh
dmesg | sed -n 's/.*Killed process [0-9]* (\([^)]*\)).*/\1/p' | tail -n 1 > out.txt
dmesg | grep -i 'killed process'
```

- The OOM killer logs `Out of memory: Killed process PID (name)` with its
  memory use. A service that "just dies" often died this way.

**Remember:** OOM kills are in `dmesg`.
