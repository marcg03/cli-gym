# Answer: A skipped folder still shows up

```sh
find repo -name .git -prune -o -type f -print > out.txt
```

- With no action at all, find wraps the whole expression: `\( ... \) -print`.
  `-prune` is true, so `.git` makes the expression true and gets printed.
- An action written by you turns that off, and it belongs to its own side of
  the `-o`: only files on the right are printed.
- `-prune` doesn't count as an action here; `-print`, `-printf`, `-exec` and
  `-delete` do.

**Remember:** after `-prune -o`, always write the action yourself.
