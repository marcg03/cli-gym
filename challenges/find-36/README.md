# Answer: Search through symlinked folders

```sh
find -L site -type f > out.txt
```

- By default (`-P`) find never follows symlinks: `site/assets` is just a link.
  `-L` follows all of them; `-H` only those named on the command line.
- With `-L`, `-type l` only matches broken links, and loops are reported, not
  followed forever. `-follow` is the old spelling.

**Remember:** `find -L`: follow symlinks.
