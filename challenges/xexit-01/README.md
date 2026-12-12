# Answer: Tell no match from an error in grep

```sh
while read -r f; do
  grep -qs secret "$f"
  if [ $? -eq 1 ]; then echo "$f"; fi
done < files.txt > out.txt
```

- grep exits 0 when a line matched, 1 when none did, 2 on an error such as a
  missing file. `if ! grep ...` lumps 1 and 2 together.
- diff and cmp use the same scheme: 0 same, 1 different, 2 trouble. `test`/`[ ]`:
  0 true, 1 false, 2 error.

**Remember:** grep: 0 match, 1 no match, 2 error (same for diff and cmp).
