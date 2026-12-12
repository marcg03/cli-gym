# Answer: Add a folder to PATH

```sh
chmod +x bin/hello
PATH="$PWD/bin:$PATH"
hello > out.txt
```

- `PATH` is a list of folders, separated by `:`. A command name is looked up in
  each, in order.
- Keep the old value with `:$PATH`, or nothing else will be found.
- To make it last, put the line in `~/.bashrc`.

**Remember:** `PATH="$dir:$PATH"`.
