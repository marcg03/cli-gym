This should list every line containing `#define`, but it stops with
`ripgrep requires at least one pattern`:

```sh
rg -n #define
```

Fix it and save its output to `out.txt`. Any order is fine.
