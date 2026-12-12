# Answer: List everything in a tree

```sh
find project > out.txt
```

- `find` walks a folder tree, down through every subfolder, and prints each path it
  finds. The first argument is where to start.
- Unlike `ls`, it prints full paths like `project/src/main.c`, ready for other
  commands.
- Paths come in the order find meets them on disk, which isn't sorted.

**Remember:** `find dir` lists a whole tree.
