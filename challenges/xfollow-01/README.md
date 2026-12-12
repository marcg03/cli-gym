# Answer: Follow a file's history across a rename

```sh
git -C repo log --follow --format=%s -- parser.py > out.txt
```

- `git log -- file` stops at the rename; `--follow` keeps going under the old
  name (one file only).
- "Follow" means other things elsewhere: `tail -f`/`-F` and `journalctl -f` keep
  printing new lines, `less +F` too; `find -L`, `cp -L` and `readlink -f` follow
  symbolic links; `curl -L` follows redirects.

**Remember:** `git log --follow -- file` crosses renames.
