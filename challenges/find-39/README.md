# Answer: Sort matches into two files in one pass

```sh
find var -name '*.log' -fprint logs.txt -o -name '*.tmp' -fprint tmp.txt
```

- `-fprint F` (also `-fprint0`, `-fprintf F FORMAT`, `-fls F`) writes to file
  F, opened once (and truncated, even with no matches).
- `-a` binds tighter than `-o`, so each name test pairs with its own
  `-fprint`. One walk of the tree, any number of outputs.

**Remember:** `-fprint FILE` prints to a file; chain branches with `-o`.
