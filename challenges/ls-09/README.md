# Answer: Group a listing by file extension

```sh
ls -X src > out.txt
```

- `-X` sorts by the text after the last dot; `-S` by size, `-t` by time, `-v`
  naturally, `-U` not at all (directory order, fastest). `--sort=WORD` names
  them.

**Remember:** `ls -X`: by extension.
