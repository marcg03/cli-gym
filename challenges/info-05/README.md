# Answer: Build an info manual

```sh
makeinfo hello.texi
```

- Texinfo is GNU's source format for manuals: `makeinfo` (texi2any) turns it
  into info, `--html` into HTML, `texi2pdf` into PDF. The name of the output
  comes from `@setfilename`: `hello.info`.
- `install-info hello.info DIR/dir` adds its entry (`@direntry`) to the dir
  menu that info opens with.

**Remember:** `makeinfo FILE.texi`.
