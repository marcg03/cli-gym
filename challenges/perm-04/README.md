# Answer: Change a whole folder tree

```sh
chmod -R g+w shared
```

- `-R` (recursive) applies the change to the folder and everything below it.
- With a number, `chmod -R 644` would also take x off the folders, and nobody
  could enter them. Symbolic changes like `g+w` are safer.

**Remember:** `chmod -R g+w dir`.
