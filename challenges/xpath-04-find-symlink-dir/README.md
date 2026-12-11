# Answer: Search inside a linked folder with find

```sh
find latest/ -type f        # or: find -H latest -type f
```

- find doesn't follow symbolic links by default, so `find latest` sees one link
  and stops. A trailing slash (`latest/`) makes the path the folder itself; `-H`
  follows links named on the command line, `-L` follows all of them.
- The same trailing-slash rule: `ls -l latest` shows the link, `ls -l latest/`
  lists the folder; `rm latest` removes the link, `rm -r latest/` removes what's
  inside the target.

**Remember:** find doesn't follow a symlink argument: `find link/` or `find -H link`.
