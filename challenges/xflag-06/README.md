# Answer: List the files that contain a word

```sh
grep -l TODO docs/* > out.txt
```

- `grep -l` prints each matching *file* once; `-L` the files without a match.
- `-l` elsewhere: `ls -l` long listing, `wc -l` lines, `ps -l` long, `bash -l`
  login shell, `systemctl -l` full lines, `ssh -l` user name.

**Remember:** `grep -l` = names of matching files; `wc -l` = line count.
