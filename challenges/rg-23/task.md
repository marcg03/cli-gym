This should list every line containing the text `free(`, but it stops with
`regex parse error` and `unclosed group`:

```sh
rg -n 'free('
```

Fix it and save its output to `out.txt`. Any order is fine.
