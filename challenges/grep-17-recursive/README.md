# Answer: Search a whole folder tree

```sh
grep -r TODO project > out.txt
```

- `-r` (recursive) searches every file in the folder and all folders below it.
- Each line comes with its path: `project/src/main.c:...`.
- The order follows the folder layout on disk, not the alphabet.

**Remember:** `grep -r pattern folder` searches a tree.
