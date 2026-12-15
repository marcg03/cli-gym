# Answer: Run nothing when there is no input

```sh
grep -l TODO src/*.c | xargs -r wc -l > out.txt
```

- GNU xargs runs the command once even with no input: `wc -l` then reads
  its own stdin and prints `0`; `xargs rm` says "missing operand". `-r`
  (`--no-run-if-empty`) skips the run. BSD xargs does this by default.

**Remember:** `xargs -r`: don't run the command on empty input.
