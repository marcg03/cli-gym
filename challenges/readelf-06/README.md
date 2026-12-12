# Answer: Read a binary's build ID

```sh
readelf -n app | sed -n 's/.*Build ID: //p' > out.txt
```

- The build ID identifies one exact build. Debuggers and `coredumpctl` use it to
  match a binary or core with its separate debug info.

**Remember:** `readelf -n` build ID.
