This command should list the files under `src` that are neither `.o` nor `.log`
files, but it lists every file:

```sh
find src -type f \( ! -name '*.o' -o ! -name '*.log' \)
```

Save the right list to `out.txt`.
