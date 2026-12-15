# Answer: List folders before files

```sh
ls --group-directories-first proj > out.txt
```

- Folders first, then everything else, each group sorted as usual. Combine
  with `-l`, `-a`, `-t` freely.

**Remember:** `ls --group-directories-first`.
