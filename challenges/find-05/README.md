# Answer: Stay near the top

```sh
find project -maxdepth 1 > out.txt
```

- `-maxdepth 1` stops find one level below the start: the start is depth 0, its
  contents depth 1.
- `-mindepth 1` would leave out `project` itself.
- Put these options before the tests like `-name`, or find warns.

**Remember:** `-maxdepth N` limits how deep find goes.
