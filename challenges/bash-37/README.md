# Answer: Lint a script

```sh
shellcheck -f gcc deploy.sh | grep -o 'SC[0-9]*' | sort -u > out.txt
shellcheck deploy.sh
shellcheck -f gcc deploy.sh       # one line per warning
```

- shellcheck finds quoting bugs, `cd` without `|| exit`, `for f in $(ls)`,
  and many more; each code has a wiki page (`shellcheck.net/wiki/SC2086`).
  Silence one with `# shellcheck disable=SC2086` above the line.

**Remember:** `shellcheck script`; codes have wiki pages.
