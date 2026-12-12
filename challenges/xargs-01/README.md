# Answer: Turn lines into arguments

```sh
xargs cat < list.txt > out.txt
```

- `cat < list.txt` would print the list itself. Many commands want names as
  arguments, not as input.
- `xargs cmd` reads words from its input and runs `cmd` with them as arguments:
  here `cat a.txt b.txt c.txt`.

**Remember:** `xargs cmd` turns input into arguments.
