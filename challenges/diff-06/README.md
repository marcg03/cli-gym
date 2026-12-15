# Answer: Compare files ignoring some lines

```sh
diff -I '^# generated' a.conf b.conf > out.txt
```

- `-I RE` ignores a hunk when every changed line in it matches RE. A hunk
  that mixes such a line with a real change is still shown whole.

**Remember:** `diff -I REGEX`: ignore changes whose lines all match.
