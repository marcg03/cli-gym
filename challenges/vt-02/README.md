# Answer: Switch virtual terminals

```sh
chvt 3
```

- `chvt N` does what Ctrl-Alt-FN does at a keyboard: it activates VT N, and
  logind starts a getty there if it has none yet.

**Remember:** `chvt N`.
