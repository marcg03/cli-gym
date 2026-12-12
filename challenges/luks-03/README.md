# Answer: Lock an encrypted disk

```sh
cryptsetup close vault     # unmount anything on it first
```

- Until it is closed, the data is readable by anyone with root on the machine.

**Remember:** `cryptsetup close name`.
