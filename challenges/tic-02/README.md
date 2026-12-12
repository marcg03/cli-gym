# Answer: Keep extended capabilities

```sh
tic -x -o ~/.terminfo foot-direct.ti
```

- Without `-x`, tic warns `unknown capability 'RGB'` and drops every
  non-standard capability, so programs lose 24-bit color, curly underlines and
  the like.

**Remember:** `tic -x` keeps extended capabilities.
