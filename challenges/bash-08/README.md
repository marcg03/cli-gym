# Answer: Read a file into an array

```sh
mapfile -t hosts < hosts.txt
echo "${hosts[2]}" > out.txt
```

- `mapfile` (also called `readarray`) puts each line in an element. `-t` drops
  the newlines.
- `hosts=($(cat hosts.txt))` would split at spaces too, and expand globs.

**Remember:** `mapfile -t arr < file`.
