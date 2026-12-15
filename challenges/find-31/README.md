# Answer: Run a command inside each match's folder

```sh
find pkgs -name Makefile -execdir touch built \;
```

- `-execdir` changes into the folder of each match and passes `./Makefile`
  as `{}`. Safer than `-exec` (no race on the path in between), and relative
  names like `built` land in the right place.
- It refuses to run if `PATH` holds a relative folder such as `.`.

**Remember:** `-execdir cmd {} \;` runs in the match's folder.
