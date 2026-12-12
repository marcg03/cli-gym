# Answer: Replace only on some lines

```sh
sed '/^primary/s/old-db/new-db/' hosts.conf > out.txt
```

- Any command can have an address, `s` too: it then only runs on matching lines.
- Line numbers and ranges work as addresses too: `2,4s/a/b/`.

**Remember:** `sed '/where/s/old/new/'` limits a replacement to some lines.
