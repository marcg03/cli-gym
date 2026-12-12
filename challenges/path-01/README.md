# Answer: Take the file name off a path

```sh
basename -a $(cat paths.txt) > out.txt
```

- `basename PATH` keeps what's after the last `/`. It takes one path; `-a`
  allows several. `-s .md` also cuts a suffix.

**Remember:** `basename path`, `-a` for several.
