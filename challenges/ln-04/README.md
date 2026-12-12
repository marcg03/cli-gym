# Answer: Make a link that works from its folder

```sh
ln -s ../scripts/tool.sh bin/tool
```

- A relative link path is read from the link's own folder, not from where you
  ran ln. `ln -s scripts/tool.sh bin/tool` points to `bin/scripts/tool.sh`.
- `ln -sr scripts/tool.sh bin/tool` works out the relative path for you.

**Remember:** relative link targets start from the link's folder.
