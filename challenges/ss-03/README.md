# Answer: List the UDP ports waiting for packets

```sh
ss -Hlun > out.txt
```

- `ss -un` lists only connected UDP sockets, usually nothing: UDP servers
  are in state `UNCONN`, which `-l` selects.
- `-a` lists all states at once. `-x` Unix sockets, `-w` raw, `-4`/`-6`.

**Remember:** For UDP, a bound socket shows up only with `-l` (or `-a`): `ss -lun`.
