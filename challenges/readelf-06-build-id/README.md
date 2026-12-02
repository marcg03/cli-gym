# Answer: Read a binary's build ID

```sh
readelf -n app          # notes; file app shows it too
```

- The build ID identifies one exact build. Debuggers and `coredumpctl` use it to
  match a binary or core with its separate debug info.

**Remember:** `readelf -n` build ID.
