# Answer: Copy a folder, turning symlinks into files

```sh
cp -rL conf export
```

- With `-r`, cp copies symlinks as symlinks (a relative link may then point
  nowhere). `-L` copies what they point to; `-H` follows only symlinks named
  on the command line; `-P` never follows.

**Remember:** `cp -L`: follow symlinks.
