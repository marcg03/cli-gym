# Answer: Trace what a script runs

```sh
bash -x count.sh 2> trace.txt
```

- `-x` prints every command after expansion, with a `+` in front, on standard
  error. You see the real values, here that `$total` never grows.
- Inside a script, `set -x` turns it on from that line, `set +x` off.

**Remember:** `bash -x script` shows what really runs.
