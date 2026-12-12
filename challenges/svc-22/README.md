# Answer: List what a unit pulls in

```sh
systemctl list-dependencies --plain greeter.service > out.txt
```

- It shows the units this one wants or requires, recursively. `--reverse` shows
  which units pull it in.

**Remember:** `systemctl list-dependencies [--reverse] name`.
