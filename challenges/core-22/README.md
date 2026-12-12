# Answer: Debug a crash systemd caught

```sh
coredumpctl debug ledger       # gdb on the latest core of ledger; then bt
```

- `coredumpctl debug` (or `gdb`) unpacks the core to a temporary file and
  starts gdb with the right executable. `--debugger=` picks another debugger,
  `--debugger-arguments=` passes it options, such as `-batch -ex bt`.
- It needs the very binary that crashed: after an update, the core no longer
  matches (the build IDs in `coredumpctl info` tell).

**Remember:** `coredumpctl debug NAME`.
