# Answer: Use a command's output in a line

```sh
echo "There are $(wc -l < list.txt) items" > out.txt
```

- `$(cmd)` runs cmd and puts its output in place, minus the trailing newline.
- It works anywhere, also in assignments: `count=$(wc -l < list.txt)`.
- Old scripts use backticks, `` `cmd` ``, which do the same but don't nest well.

**Remember:** `$(cmd)` inserts a command's output.
