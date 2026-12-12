# Answer: Keep a backup with sed -i

```sh
sed -i.orig 's/debug=true/debug=false/' app.conf
```

- `-i` takes an *optional* suffix, which must be glued to it: `-i.orig`. With a
  space (`sed -i .orig 's/...'`), GNU sed takes `-i` with no backup and reads
  `.orig` as the script, which fails. BSD/macOS sed is the opposite: there `-i ''` is needed
  for no backup.
- Optional arguments are always glued: `-i.orig`, `--in-place=.orig`. `perl
  -i.bak` works the same way. Required arguments may be separate or glued:
  `-o out` or `-oout`, `--output out` or `--output=out`.

**Remember:** Optional option arguments must be glued: `sed -i.orig`, `--in-place=.orig`.
