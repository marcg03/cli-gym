# Answer: Search inside a binary file

```sh
grep -a key= data.bin > out.txt
```

- On a file with NUL bytes, grep prints only "binary file matches". `-a`
  (`--text`) treats it as text and prints the lines.
- `-a` elsewhere: `ls -a` show dotfiles, `cp -a` archive (keep everything,
  recursive), `rsync -a` archive, `uname -a` all, `git commit -a` all tracked
  changes.

**Remember:** `grep -a` reads a binary file as text; `cp -a`/`rsync -a` = archive.
