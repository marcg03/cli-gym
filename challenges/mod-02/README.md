# Answer: Read what a module is for

```sh
modinfo -F description veth > out.txt
```

- `modinfo veth` alone prints every field: description, author, license,
  depends, parameters. `-F` keeps one.

**Remember:** `modinfo -F description name`.
