# Answer: Pick one document from many

```sh
yq '.kind' all.yaml | grep -v '^---$' > out.txt
```

- yq runs on each document. `select(.kind == "Service")` keeps some,
  `document_index` (`di`) says which one; `yq ea` evaluates all as one stream.

**Remember:** yq handles multi-document files per document.
