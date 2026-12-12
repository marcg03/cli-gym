# Answer: Split on another character

```sh
awk -F: '{print $1, $7}' passwd.txt > out.txt
```

- `-F` sets the field separator. With `-F:`, fields are split at every `:`.
- Unlike spaces, two `:` in a row mean an empty field between them.

**Remember:** `awk -F:` splits on colons.
