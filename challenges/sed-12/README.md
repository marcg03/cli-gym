# Answer: Print the lines between two patterns

```sh
sed -n '/BEGIN SIGNATURE/,/END SIGNATURE/p' mail.txt > out.txt
```

- Both ends of a range can be patterns: from a line matching the first to the next
  line matching the second.
- With `d` instead of `p` (and no `-n`) the block is removed instead.

**Remember:** `sed -n '/start/,/end/p'` prints a block.
