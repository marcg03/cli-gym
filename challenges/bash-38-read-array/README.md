# Answer: Split a line into an array

```sh
IFS=, read -ra f < line.txt
echo "${f[2]}" > out.txt
```

- `-a` reads into an array; `IFS=,` before `read` applies to that command only.
  Spaces stay part of fields unless IFS contains a space. Indexes start at 0.

**Remember:** `IFS=, read -ra arr`.
