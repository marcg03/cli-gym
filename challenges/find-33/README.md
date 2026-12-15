# Answer: List paths relative to the starting folder

```sh
find project -type f -printf '%P\n' > out.txt
```

- `%p` is the full path, `%P` the path with the starting point removed,
  `%f` the name alone, `%h` the folder part, `%H` the starting point.
- `cd project && find . -type f` gives `./src/main.c` instead.

**Remember:** `-printf '%P\n'`: path below the starting point.
