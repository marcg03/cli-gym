# Answer: List what an object file needs

```sh
nm -u lib.o
```

- `-u` lists only undefined symbols: what the linker must find in other objects
  or libraries. `undefined reference to` errors come from these.

**Remember:** `nm -u`.
