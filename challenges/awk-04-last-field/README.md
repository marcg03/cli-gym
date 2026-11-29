# Answer: Print the last field

```sh
awk '{print $NF}' paths.txt > out.txt
```

- `NF` (number of fields) holds how many fields the current line has.
- `$NF` is therefore the last field, and `$(NF-1)` the one before it.

**Remember:** `$NF` is the last column.
