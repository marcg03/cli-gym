# Answer: Move the first line to the end

```sh
sed -e '1{h;d}' -e '$G' table.txt > out.txt
```

- sed has a second buffer, the hold space. `h` / `H` copy / append the
  pattern space to it, `g` / `G` copy / append it back, `x` swaps them.
- `1{h;d}` stores line 1 and deletes it from the output; `$G` adds it after
  the last line. `sed -n '1!G;h;$p'` reverses a file the same way.

**Remember:** `h` copies to the hold space, `G` appends it back.
