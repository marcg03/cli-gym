# Answer: A glob that matches nothing

```sh
rg -n -g 'src/**' -g '!src/vendor/**' UnloadModel > out.txt
```

- A `-g` glob is text that rg compares with paths like `src/main.c`, which have
  no `./` in front, so a glob starting with `./` never matches.
- As an exclusion it is worse: `-g '!./src/vendor/**'` skips nothing, and rg says
  nothing about it.
- `rg UnloadModel ./src` works, because there `./src` is a real path that rg hands
  to the kernel to open. For one folder that is the simpler way to write it.

**Remember:** no `./` in a `-g` glob.
