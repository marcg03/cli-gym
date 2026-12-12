# Answer: Print only the matched part

```sh
rg -o -N --no-filename 'timeout=(\d+)' -r '$1' > out.txt
rg -oN --no-filename 'timeout=(\d+)' -r '$1'
```

- `-o` prints only the match. `-r` replaces it in the output (the files don't
  change): `$1` is the first group. `-N` drops line numbers.

**Remember:** `-o` match only, `-r '$1'` rewrites the output.
