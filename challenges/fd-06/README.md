# Answer: Leave a folder out

```sh
fd -e md -E docs > out.txt
```

- `-E GLOB` excludes matching paths; repeat it for more.

**Remember:** `fd -E glob`.
