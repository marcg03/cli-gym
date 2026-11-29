# Answer: Replace paths: use another delimiter

```sh
sed 's|/usr/local/bin|/opt/tools/bin|g' paths.txt > out.txt
```

- The character after `s` is the delimiter. It doesn't have to be `/`: `|`, `#` or
  `:` work too.
- With `/` you would have to escape every slash: `s/\/usr\/local\/bin/.../`.

**Remember:** `s|a/b|c/d|` avoids escaping slashes.
