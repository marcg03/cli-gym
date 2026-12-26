Inside `shop`, `rg -n -g '!/dist' price` skips the generated `dist` folder. Run
from here, it doesn't skip it any more:

```sh
rg -n -g '!/dist' price shop
```

Fix the glob and save the output to `out.txt`, with paths that start with `shop/`.
`shop/src/dist` is real source and must be searched. Any order is fine.
