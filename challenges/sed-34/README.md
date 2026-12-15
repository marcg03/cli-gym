# Answer: Put an ampersand in a replacement

```sh
sed 's/ACME/AT\&T/g' firms.txt > out.txt
```

- In the replacement, `&` stands for what matched and `\1`..`\9` for groups.
  Escape `&`, `\` and the delimiter to get them literally.
- Inserting a shell variable (`s/x/$v/`) breaks the same way when `$v`
  holds `&`, `/` or `\`.

**Remember:** `&` in a replacement = the whole match; `\&` = a literal `&`.
