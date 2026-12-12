# Answer: Preview what rsync would change

```sh
rsync -a --delete -n -i site/ backup/ > out.txt
```

- `-n` (`--dry-run`) changes nothing. `-i` itemizes: `>f+++++++++` new file,
  `>f.st......` changed size/time, `*deleting` removal, `cd+++++++++` new folder.

**Remember:** `-n` dry run, `-i` itemize.
