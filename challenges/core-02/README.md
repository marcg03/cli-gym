# Answer: Backtrace a core dump

```sh
gdb -q -batch -ex bt ./parse core
```

- `bt` works on a core just as on a live crash: frame `#0` is where it died
  (`field_count`, reading `l->text` of the NULL line), each next frame is its
  caller, down to `main`. gdb also prints frame `#0` once on loading the core,
  hence the `uniq`.
- With a core you can't run or step: you can only look (bt, frame, print, x,
  info registers).

**Remember:** `gdb -batch -ex bt ./prog core`.
