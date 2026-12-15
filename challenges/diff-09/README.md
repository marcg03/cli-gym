# Answer: Compare files that differ only in line endings

```sh
diff --strip-trailing-cr local.txt remote.txt > out.txt
```

- One file has Windows line endings (`\r\n`), so every line differs by a
  `\r`. `--strip-trailing-cr` ignores it; `cat -A` shows it as `^M`.

**Remember:** `diff --strip-trailing-cr`.
