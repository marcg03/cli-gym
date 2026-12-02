# Answer: Find the heaviest path in a closure

```sh
nix path-info -rs ./result | sort -nk2 | tail -n 1 | awk '{print $1}' > out.txt
```

- `-r` lists the whole closure, `-s` gives each path's own size (`-S` would
  give each one's closure size, and app would win). Here it's icu.
- `-h` makes the sizes readable, but then they no longer sort with `sort -n`.

**Remember:** `nix path-info -rs | sort -nk2` = what is heavy.
