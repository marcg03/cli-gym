# Answer: List files whose contents match

```sh
find etc -name '*.conf' -exec grep -qx 'debug=true' {} \; -print > out.txt
```

- `-exec ... \;` succeeds or fails with the command's exit status, so the
  `-print` after it runs only for files where grep found the line.
- With `{} +` it is always true: no filtering. `grep -rlx --include='*.conf'`
  is the grep-only way.

**Remember:** `-exec cmd {} \;` is a test: true when cmd exits 0.
