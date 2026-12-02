# Answer: Build names from each argument

```sh
parallel ./convert.sh {} {.}.md ::: *.txt
```

- `{}` the argument, `{.}` without extension, `{/}` without folder, `{//}` the
  folder only, `{/.}` both. With no `{}`, the argument goes at the end.

**Remember:** `{}` `{.}` `{/}` `{//}`.
