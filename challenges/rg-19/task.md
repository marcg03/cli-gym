This should search the C code in `src`, except for the bundled `src/vendor`, but it
finds nothing:

```sh
rg -n -g './src/**' -g '!./src/vendor/**' UnloadModel
```

Fix it and save its output to `out.txt`. `src/raylib/vendor` is not the bundled one
and must be searched. Any order is fine.
