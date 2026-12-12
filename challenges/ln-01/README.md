# Answer: Make a symbolic link

```sh
ln -s releases/v3 latest
```

- The order is like cp: target first, then the new link's name.
- A symbolic link holds a path. If the target goes away, the link breaks.

**Remember:** `ln -s target linkname`.
