# Answer: Which files did a package install

```sh
.venv/bin/pip show -f geo > out.txt
```

- `pip show` gives version, location, `Requires` and `Required-by`; `-f`
  adds the files. `pip list` lists everything, `pip list --outdated` what
  can be upgraded, `pip inspect` all of it as JSON.

**Remember:** `pip show -f PKG`.
