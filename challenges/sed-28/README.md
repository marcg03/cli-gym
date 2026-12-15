# Answer: Split matching lines into another file

```sh
sed -e '/ERROR/w errors.txt' -e '/ERROR/d' app.log > out.txt
```

- `w FILE` writes the pattern space to FILE (created or truncated when sed
  starts, even if nothing matches). The `s///w FILE` flag writes only the lines
  where a substitution happened.
- `w /dev/stderr` sends lines to stderr.

**Remember:** `w FILE` writes the line to FILE.
