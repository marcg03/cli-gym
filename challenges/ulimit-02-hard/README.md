# Answer: Read the hard limit

```sh
ulimit -Hn > out.txt     # -Sn for the soft one
```

- The soft limit is what applies; a user can raise it up to the hard limit.
  Only root raises the hard limit. Services set them with `LimitNOFILE=`.

**Remember:** `ulimit -S` soft, `-H` hard.
