# Answer: Read where a link points

```sh
readlink current > out.txt
```

- `readlink` prints the link's path as stored. `readlink -f` follows every link
  to the final absolute path.

**Remember:** `readlink link`, `readlink -f`.
