# Answer: Set permissions while copying

```sh
rsync -a --chmod=D755,F644 site/ public/
```

- `--chmod` applies chmod-style changes to what is written; `D` and `F`
  prefixes limit a rule to folders or files: `--chmod=Dg+s,ug+w,Fo-w`.

**Remember:** `--chmod=D...,F...`.
