# Answer: Make a man page from Markdown

```sh
pandoc -s -t man greet.md -o greet.1
```

- `-t man` writes roff. Without `-s` (`--standalone`) pandoc writes only the
  body: no `.TH`, so no title line. The title block `% GREET(1)` fills `.TH`.

**Remember:** `pandoc -s -t man FILE.md -o FILE.1`.
