# Answer: Read a kernel setting

```sh
sysctl vm.swappiness           # vm.swappiness = 60
sysctl -n vm.swappiness        # only the value
cat /proc/sys/vm/swappiness    # the same thing as a file
sysctl -a | grep swap          # search all of them
```

- Every sysctl is a file under `/proc/sys/`, with the dots as slashes.

**Remember:** `sysctl -n key` reads a value.
