This command should print the bare name of each file under `docs`, but they all end
up on one line:

```sh
find docs -type f -printf '%f'
```

Save the names to `out.txt`, one per line.
