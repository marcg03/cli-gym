# Answer: Pick the debug file that matches a core

```sh
eu-unstrip -n --core core            # build ID of each module in the core
readelf -n debug/*.debug | grep -e File -e 'Build ID'
gdb -e ledger -s debug/ledger-b.debug -c core   # the matching one, then: bt
```

- gdb never checks that a debug file loaded by hand (`symbol-file`, `-s`)
  belongs to the binary: a different build gives real function names and
  lines that are simply wrong. Here each wrong file names another function.
- The build ID (a hash the linker writes into the `.note.gnu.build-id` note)
  is the check: the core holds each module's ID (the first page of every
  mapped ELF is dumped, notes included), and `eu-unstrip -n --core` lists them.
- gdb does check build IDs when it finds debug files by itself (the
  `.build-id` folder, debuginfod).

**Remember:** Match build IDs first (`eu-unstrip -n --core`, `readelf -n`), then load that debug file.
